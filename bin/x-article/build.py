#!/usr/bin/env python3
"""Export a Writing post as an X (Twitter) Article.

Usage (with the local preview running on port 4000):
    bin/x-article/build.py _posts/2026-12-15-twilight-of-heroism
    bin/x-article/build.py _posts/<folder> --url http://127.0.0.1:4000/writing/2026/<slug>/ --cover-y 0.19

Writes <post folder>/xarticle/{en,tc,sc}/ (git-ignored, never published), each with:
    copy.html   one-click copy sheet: open it served over http, click a card, paste into X
    article.md  the same article as Markdown
    cover.png   5:2 crop of img/banner.jpg for the article cover
    figure-N.png  tables and figures rendered as images (X Articles has no tables)
Serve the sheets with:  python3 -m http.server 8000 --bind 127.0.0.1 -d <post folder>/xarticle
The tc/sc versions are made only when the post has zh.md.

Needs: pandoc, ImageMagick (convert), node 22+, and Google Chrome (started headless if not
already listening on port 9333). Footnotes become [n] markers plus a Notes list; tables and
the HTML figures become images; the embedded X card becomes its post link.
"""
import argparse, base64, html, os, re, shutil, subprocess, sys, tempfile, time, urllib.parse, urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))


def site_url():
    m = re.search(r"^url:\s*(\S+)", open(os.path.join(ROOT, "_config.yml"), encoding="utf-8").read(), re.M)
    return m.group(1).rstrip("/") if m else ""


def ensure_chrome():
    try:
        urllib.request.urlopen("http://127.0.0.1:9333/json/version", timeout=2)
        return None
    except Exception:
        pass
    exe = shutil.which("google-chrome") or shutil.which("chromium") or "/opt/google/chrome/chrome"
    prof = tempfile.mkdtemp(prefix="xarticle-chrome-")
    proc = subprocess.Popen([exe, "--headless=new", "--remote-debugging-port=9333", f"--user-data-dir={prof}",
                             "--no-first-run", "about:blank"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    for _ in range(50):
        try:
            urllib.request.urlopen("http://127.0.0.1:9333/json/version", timeout=1); break
        except Exception:
            time.sleep(0.2)
    return proc


def node(*args):
    subprocess.run(["node", os.path.join(HERE, "cdp.mjs"), *args], check=True,
                   stderr=subprocess.DEVNULL)


def fragment(page_url, lang, base):
    """Return (title, article HTML) for one language version of the post."""
    h = urllib.request.urlopen(page_url).read().decode()
    title = re.search(r'<h1 class="post-title">(.*?)</h1>', h, re.S).group(1).strip()
    sub = re.search(r'<p class="post-subtitle">(.*?)</p>', h, re.S)
    i = h.find('<div id="markdown-content">'); j = h.find('<section class="post-citation"')
    body = h[i + len('<div id="markdown-content">'):j if j > 0 else None]
    notes = {}
    fm = re.search(r'<div class="footnotes" role="doc-endnotes">.*?</ol>\s*</div>', body, re.S)
    if fm:
        for fid, txt in re.findall(r'<li id="fn:([^"]+)"[^>]*>(.*?)</li>', fm.group(0), re.S):
            txt = re.sub(r'\s*<a href="#fnref:[^"]*"[^>]*>.*?</a>', '', txt, flags=re.S)
            notes[fid] = re.sub(r'</?p>', '', txt).strip()
        body = body.replace(fm.group(0), '')
    order = []
    def ref(m):
        if m.group(1) not in order: order.append(m.group(1))
        return '[%d]' % (order.index(m.group(1)) + 1)
    body = re.sub(r'<sup id="fnref:([^"]+)"[^>]*>.*?</sup>', ref, body, flags=re.S)
    body = re.sub(r'<script.*?</script>|<style.*?</style>', '', body, flags=re.S)
    n = [0]
    def fig(m):
        n[0] += 1
        return f'<p><img src="figure-{n[0]}.png" alt="figure-{n[0]}"></p>'
    body = re.sub(r'<table.*?</table>|<figure class="(?:layer-pyramid|depth-ladder)".*?</figure>', fig, body, flags=re.S)
    body = re.sub(r'<a class="x-card" href="([^"]+)".*?</a>', r'<p>\1</p>', body, flags=re.S)
    body = re.sub(r'</?(div|span|nav)[^>]*>', '', body)
    body = re.sub(r'\s(class|id|target|rel|role|aria-[a-z]+|style)="[^"]*"', '', body)
    path = urllib.parse.urlparse(page_url).path
    link = base + path
    if lang == "en":
        notes_h, orig = "Notes", f'<p>Originally published at <a href="{link}">{link}</a></p>'
    else:
        notes_h, orig = "註釋", f'<p>原文刊於 <a href="{link}">{link}</a></p>'
    notes_html = '<h2>%s</h2><ol>%s</ol>' % (notes_h, ''.join(f'<li>{notes[f]}</li>' for f in order)) if order else ''
    sub_html = f'<p><em>{sub.group(1).strip()}</em></p>' if sub else ''
    return title, f'<h1>{title}</h1>' + sub_html + body + notes_html + orig


def to_markdown(frag_html):
    return subprocess.run(["pandoc", "-f", "html", "-t", "gfm-raw_html", "--wrap=none"],
                          input=frag_html, capture_output=True, text=True, check=True).stdout


def copy_sheet(folder):
    md = open(f'{folder}/article.md', encoding='utf-8').read()
    title = re.match(r'# (.*)\n', md).group(1)
    md = md[md.find('\n')+1:]
    frag = subprocess.run(['pandoc','-f','gfm','-t','html','--wrap=none'], input=md, capture_output=True, text=True).stdout
    def b64(f): return 'data:image/png;base64,' + base64.b64encode(open(f'{folder}/{f}','rb').read()).decode()
    # split into text / image / link blocks
    parts = re.split(r'(<p><img src="[^"]+"[^>]*/?></p>|<p>https://x\.com/[^<]+</p>|<p><a href="https://x\.com/[^"]+">[^<]*</a></p>)', frag)
    blocks = []
    for p in parts:
        if not p.strip(): continue
        m = re.match(r'<p><img src="([^"]+)"', p)
        u = re.search(r'(https://x\.com/[^<"]+)', p) if p.startswith('<p>') and 'x.com/' in p and len(p) < 200 else None
        if m: blocks.append(('img', m.group(1)))
        elif u: blocks.append(('link', u.group(1)))
        else: blocks.append(('text', p))
    cards = []
    cards.append(f'<section class="card"><div class="lab">Title</div><div class="txt plain">{html.escape(title)}</div><button data-kind="plain">Copy title</button></section>')
    if os.path.exists(f'{folder}/cover.png'):
        cards.append(f'<section class="card"><div class="lab">Cover image (upload as the article cover)</div><img src="{b64("cover.png")}"><button data-kind="img">Copy cover</button></section>')
    n = 0
    for k, v in blocks:
        n += 1
        if k == 'text':
            cards.append(f'<section class="card"><div class="lab">Part {n}: text</div><div class="txt rich">{v}</div><button data-kind="rich">Copy text</button></section>')
        elif k == 'img':
            cards.append(f'<section class="card"><div class="lab">Part {n}: image</div><img src="{b64(v)}"><button data-kind="img">Copy image</button></section>')
        else:
            cards.append(f'<section class="card"><div class="lab">Part {n}: embedded post (paste the link on its own line)</div><div class="txt plain">{v}</div><button data-kind="plain">Copy link</button></section>')
    doc = f'''<!doctype html><html><head><meta charset="utf-8"><title>{html.escape(title)} for X</title>
    <style>
    body{{font:16px/1.6 system-ui,sans-serif;max-width:760px;margin:2rem auto;padding:0 1rem;color:#111;background:#f6f7f9}}
    h1{{font-size:1.2rem}} .how{{color:#555;font-size:14px}}
    .card{{background:#fff;border:1px solid #ddd;border-radius:10px;padding:1rem 1.2rem;margin:1rem 0;position:relative}}
    .card.done{{border-color:#1d9bf0;background:#f2f9ff}}
    .lab{{font-size:12px;text-transform:uppercase;letter-spacing:.05em;color:#888;margin-bottom:.4rem}}
    .txt.rich{{max-height:220px;overflow:auto}} img{{max-width:100%;border-radius:6px;display:block}}
    button{{margin-top:.7rem;background:#111;color:#fff;border:0;border-radius:999px;padding:.45rem 1.1rem;font-size:14px;cursor:pointer}}
    .done button{{background:#1d9bf0}}
    </style></head><body>
    <h1>{html.escape(title)}: X Article copy sheet</h1>
    <p class="how">Go down the cards in order. Click a button, then paste (Ctrl+V / Cmd+V) into the X article editor. Text keeps its headings, italics and links; images paste straight in. Cards turn blue once copied.</p>
    {''.join(cards)}
    <script>
    document.querySelectorAll('.card button').forEach(b=>b.addEventListener('click',async()=>{{
      const card=b.closest('.card'), kind=b.dataset.kind, label=b.textContent;
      try{{
        if(kind==='img'){{
          const img=card.querySelector('img'); const blob=await (await fetch(img.src)).blob();
          await navigator.clipboard.write([new ClipboardItem({{'image/png':blob}})]);
        }} else if(kind==='rich'){{
          const el=card.querySelector('.txt');
          await navigator.clipboard.write([new ClipboardItem({{'text/html':new Blob([el.innerHTML],{{type:'text/html'}}),'text/plain':new Blob([el.innerText],{{type:'text/plain'}})}})]);
        }} else {{
          await navigator.clipboard.writeText(card.querySelector('.txt').innerText.trim());
        }}
        card.classList.add('done'); b.textContent='Copied ✓'; setTimeout(()=>b.textContent=label,1500);
      }}catch(e){{
        const r=document.createRange(); r.selectNodeContents(card.querySelector('.txt,img')); const s=getSelection(); s.removeAllRanges(); s.addRange(r);
        document.execCommand('copy'); card.classList.add('done'); b.textContent='Copied ✓';
      }}
    }}));
    </script></body></html>'''
    open(f'{folder}/copy.html','w',encoding='utf-8').write(doc)
    print(folder, len(cards), 'cards', [k for k,_ in blocks])

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("post", help="post folder, e.g. _posts/2026-12-15-twilight-of-heroism")
    ap.add_argument("--url", help="post URL on the local preview (default: guessed from the folder name)")
    ap.add_argument("--cover-y", type=float, default=0.19, help="top of the 5:2 cover crop, as a fraction of banner height")
    a = ap.parse_args()
    post = os.path.abspath(a.post)
    m = re.match(r"(\d{4})-\d\d-\d\d-(.+)", os.path.basename(post))
    url = a.url or f"http://127.0.0.1:4000/writing/{m.group(1)}/{m.group(2)}/"
    url = url if url.endswith("/") else url + "/"
    out = os.path.join(post, "xarticle")
    has_zh = os.path.exists(os.path.join(post, "zh.md"))
    langs = [("en", url, url + "?lang=en")]
    if has_zh:
        langs += [("tc", url + "zh.html", url + "zh.html?lang=tc"), ("sc", None, url + "zh.html?lang=sc")]
    chrome = ensure_chrome()
    base = site_url()
    try:
        tc_frag = None
        for lang, src, shot_url in langs:
            d = os.path.join(out, lang); os.makedirs(d, exist_ok=True)
            if lang == "sc":
                with tempfile.TemporaryDirectory() as tmp:
                    open(f"{tmp}/in.html", "w", encoding="utf-8").write(tc_frag)
                    node("tosc", f"{tmp}/in.html", f"{tmp}/out.html")
                    frag = open(f"{tmp}/out.html", encoding="utf-8").read()
                frag = frag.replace("zh.html\"", "zh.html?lang=sc\"").replace("zh.html<", "zh.html?lang=sc<")
            else:
                _, frag = fragment(src, lang, base)
                if lang == "tc": tc_frag = frag
            for f in os.listdir(d):
                if f.startswith("figure-"): os.remove(os.path.join(d, f))
            node("figures", shot_url, d)
            banner = os.path.join(post, "img", "banner.jpg")
            if os.path.exists(banner):
                w, hgt = map(int, subprocess.run(["identify", "-format", "%w %h", banner], capture_output=True, text=True).stdout.split())
                ch = w * 2 // 5; y = min(int(hgt * a.cover_y), hgt - ch)
                subprocess.run(["convert", banner, "-crop", f"{w}x{ch}+0+{y}", "+repage", os.path.join(d, "cover.png")], check=True)
            open(os.path.join(d, "article.md"), "w", encoding="utf-8").write(to_markdown(frag))
            copy_sheet(d)
    finally:
        if chrome: chrome.terminate()
    print("Serve with: python3 -m http.server 8000 --bind 127.0.0.1 -d", out)


if __name__ == "__main__":
    main()
