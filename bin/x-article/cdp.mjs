// Headless-Chrome helpers for build.py (Chrome DevTools on port 9333).
//   node cdp.mjs figures <page-url> <out-dir>   -> figure-N.png for each table/figure, black background
//   node cdp.mjs tosc <in.html> <out.html>      -> Traditional to Simplified Chinese (same OpenCC as the site)
const [, , cmd, a, b] = process.argv;
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const t = await (await fetch("http://127.0.0.1:9333/json")).json();
const ws = new WebSocket(t.find((x) => x.type === "page").webSocketDebuggerUrl);
await new Promise((r) => (ws.onopen = r));
let id = 0;
const p = {};
ws.onmessage = (e) => { const m = JSON.parse(e.data); if (p[m.id]) { p[m.id](m.result); delete p[m.id]; } };
const send = (method, params = {}) => new Promise((r) => { p[++id] = r; ws.send(JSON.stringify({ id, method, params })); });
const ev = async (x) => {
  const o = await send("Runtime.evaluate", { expression: x, awaitPromise: true, returnByValue: true });
  if (o.exceptionDetails) throw new Error(JSON.stringify(o.exceptionDetails).slice(0, 400));
  return o.result?.value;
};
const fs = await import("fs");

if (cmd === "figures") {
  const origin = new URL(a).origin;
  await send("Emulation.setDeviceMetricsOverride", { width: 1000, height: 1400, deviceScaleFactor: 2, mobile: false });
  await send("Page.navigate", { url: origin + "/" }); await sleep(2000);
  await ev(`localStorage.setItem('theme','dark')`);
  await send("Page.navigate", { url: a }); await sleep(7000);
  await ev(`(()=>{const st=document.createElement('style');st.textContent=
    ':root,html,body{--global-bg-color:#000!important;background:#000!important}'+
    '#navbar,.navbar,header.fixed-top,.post-toc,.sn-ref,.sidenote{display:none!important}'+
    '#markdown-content table{background:#000}';document.head.appendChild(st)})()`);
  const H = await ev("document.documentElement.scrollHeight");
  await send("Emulation.setDeviceMetricsOverride", { width: 1000, height: H, deviceScaleFactor: 2, mobile: false });
  await sleep(2500);
  const rects = await ev(`[...document.querySelectorAll('#markdown-content table, #markdown-content figure.layer-pyramid, #markdown-content figure.depth-ladder')].map(e=>{
    const r=e.getBoundingClientRect(), top=e.tagName==='TABLE'?6:24;
    return {x:r.left-24,y:r.top+scrollY-top,w:r.width+48,h:r.height+top+24}})`);
  for (const [i, r] of rects.entries()) {
    const s = await send("Page.captureScreenshot", { format: "png", clip: { x: r.x, y: r.y, width: r.w, height: r.h, scale: 1 } });
    fs.writeFileSync(`${b}/figure-${i + 1}.png`, Buffer.from(s.data, "base64"));
  }
  await ev(`localStorage.removeItem('theme')`);
  console.log(rects.length);
} else if (cmd === "tosc") {
  await send("Page.navigate", { url: "about:blank" }); await sleep(500);
  const src = fs.readFileSync(a, "utf8");
  const out = await ev(`(async()=>{
    await new Promise((res,rej)=>{const s=document.createElement('script');s.src='https://cdn.jsdelivr.net/npm/opencc-js@1.0.5/dist/umd/t2cn.js';s.onload=res;s.onerror=rej;document.head.appendChild(s)});
    const c=OpenCC.Converter({from:'hk',to:'cn'});
    const box=document.createElement('div');box.innerHTML=${JSON.stringify(src)};
    const w=document.createTreeWalker(box,NodeFilter.SHOW_TEXT);let n;while(n=w.nextNode())n.nodeValue=c(n.nodeValue);
    return box.innerHTML})()`);
  fs.writeFileSync(b, out);
}
process.exit(0);
