---
layout: default
permalink: /publications/
title: Publications
description: publications in reversed chronological order.
nav: true
nav_order: 2
---

<!-- _pages/publications.md -->

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,500;0,600;1,500&family=EB+Garamond:ital,wght@0,400;0,500;1,400&display=swap">

<style>
.pubx {
  --px-serif: "EB Garamond", Georgia, "Times New Roman", serif;
  --px-display: "Cormorant Garamond", "EB Garamond", Georgia, serif;
  --px-rule: var(--global-divider-color);
  --px-ink: var(--global-text-color);
  --px-muted: var(--global-text-color-light);
  --px-accent: var(--global-theme-color);
  color: var(--px-ink);
}

/* ---------- masthead ---------- */
.pubx-masthead {
  text-align: center;
  padding: 1.5rem 0 2rem;
}
.pubx-eyebrow {
  font-family: var(--px-serif);
  font-variant: small-caps;
  letter-spacing: 0.25em;
  font-size: 0.95rem;
  color: var(--px-muted);
  margin-bottom: 0.4rem;
}
.pubx-title {
  font-family: var(--px-display);
  font-weight: 600;
  font-size: clamp(2.6rem, 7vw, 4.4rem);
  line-height: 1.02;
  margin: 0;
}
.pubx-title em {
  font-style: italic;
  font-weight: 500;
  color: var(--px-accent);
}
.pubx-desc {
  font-family: var(--px-serif);
  font-size: 1.15rem;
  color: var(--px-muted);
  margin: 0.6rem 0 0;
}
.pubx-desc a {
  color: var(--px-accent);
}
.pubx-stats {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 0;
  margin: 1.8rem auto 0;
  max-width: 560px;
}
.pubx-stat {
  flex: 1 1 0;
  min-width: 120px;
  padding: 0.2rem 1rem;
  border-left: 1px solid var(--px-rule);
}
.pubx-stat:first-child {
  border-left: 0;
}
.pubx-stat b {
  display: block;
  font-family: var(--px-display);
  font-weight: 600;
  font-size: 2.4rem;
  line-height: 1;
  color: var(--px-accent);
}
.pubx-stat span {
  font-family: var(--px-serif);
  font-variant: small-caps;
  letter-spacing: 0.12em;
  font-size: 0.95rem;
  color: var(--px-muted);
}

/* ---------- toolbar ---------- */
.pubx-toolbar {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 0.8rem;
  padding: 1rem 0;
  border-top: 1px solid var(--px-rule);
  border-bottom: 1px solid var(--px-rule);
  margin-bottom: 0.5rem;
  position: sticky;
  top: 56px;
  z-index: 5;
  background: var(--global-bg-color);
}
.pubx-chips {
  display: flex;
  flex-wrap: wrap;
  gap: 0.45rem;
}
.pubx-chips button {
  font-family: var(--px-serif);
  font-size: 1rem;
  background: transparent;
  color: var(--px-muted);
  border: 1px solid var(--px-rule);
  border-radius: 999px;
  padding: 0.15rem 0.95rem;
  cursor: pointer;
  transition: all 0.2s ease;
}
.pubx-chips button:hover {
  color: var(--px-accent);
  border-color: var(--px-accent);
}
.pubx-chips button[aria-pressed="true"] {
  background: var(--px-accent);
  border-color: var(--px-accent);
  color: var(--global-hover-text-color);
}
.pubx-chips button .n {
  opacity: 0.7;
  font-size: 0.85em;
  margin-left: 0.25rem;
}
.pubx-search {
  font-family: var(--px-serif);
  font-size: 1rem;
  color: var(--px-ink);
  background: transparent;
  border: 0;
  border-bottom: 1px solid var(--px-rule);
  padding: 0.2rem 0.2rem;
  width: 15rem;
  max-width: 100%;
  outline: none;
  transition: border-color 0.2s ease;
}
.pubx-search:focus {
  border-bottom-color: var(--px-accent);
}
.pubx-search::placeholder {
  color: var(--px-muted);
  font-style: italic;
}

/* ---------- year headings ---------- */
.pubx .publications h2.bibliography {
  font-family: var(--px-display);
  font-weight: 600;
  font-size: 2.6rem;
  color: var(--px-accent);
  text-align: left;
  border-top: 0;
  border-bottom: 1px solid var(--px-rule);
  margin: 2.4rem 0 0.4rem;
  padding: 0 0 0.3rem;
  top: 0;
  display: flex;
  align-items: baseline;
  gap: 0.8rem;
}
.pubx .publications h2.bibliography .pubx-count {
  font-family: var(--px-serif);
  font-variant: small-caps;
  letter-spacing: 0.12em;
  font-size: 0.95rem;
  font-weight: 400;
  color: var(--px-muted);
}

/* ---------- entries ---------- */
.pubx .publications ol.bibliography li {
  border-radius: 10px;
  padding: 1.1rem 0.9rem;
  margin: 0.4rem -0.9rem;
  transition: background-color 0.25s ease;
}
.pubx .publications ol.bibliography li:hover {
  background: color-mix(in srgb, var(--px-accent) 6%, transparent);
}
.pubx .publications ol.bibliography li.is-hidden,
.pubx .publications .is-hidden {
  display: none !important;
}
.pubx .publications .abbr {
  display: flex;
  flex-direction: column;
  gap: 0.55rem;
}
.pubx .publications .abbr .badge {
  font-family: var(--px-serif);
  font-size: 0.85rem;
  font-weight: 500;
  letter-spacing: 0.04em;
  background: var(--px-accent);
  color: var(--global-hover-text-color) !important;
  border: 1px solid var(--px-accent);
  border-radius: 999px !important;
  padding: 0.25rem 0.5rem;
  margin: 0;
}
.pubx .publications .abbr .badge.is-preprint {
  background: transparent;
  color: var(--px-muted) !important;
  border-color: var(--px-muted);
}
.pubx .publications .abbr figure {
  margin: 0;
}
.pubx .publications .abbr .preview {
  border-radius: 8px !important;
  box-shadow: 0 1px 2px rgba(0, 0, 0, 0.08), 0 4px 14px rgba(0, 0, 0, 0.06) !important;
  transition: transform 0.3s ease;
}
.pubx .publications li:hover .abbr .preview {
  transform: translateY(-2px) scale(1.02);
}
.pubx .publications .title {
  font-family: var(--px-display);
  font-weight: 600;
  font-size: 1.45rem;
  line-height: 1.2;
  margin-bottom: 0.3rem;
}
.pubx .publications .author {
  font-family: var(--px-serif);
  font-size: 1.04rem;
  line-height: 1.5;
  color: var(--px-muted);
}
.pubx .publications .author em {
  font-style: normal;
  font-weight: 500;
  color: var(--px-ink);
  border-bottom: 2px solid var(--px-accent);
}
.pubx .publications .author a {
  color: var(--px-muted);
  border-bottom: 1px dotted var(--px-muted);
}
.pubx .publications .periodical {
  font-family: var(--px-serif);
  font-size: 1.04rem;
  color: var(--px-ink);
  margin-top: 0.15rem;
}
.pubx .publications .periodical:empty {
  display: none;
}
.pubx .publications .links {
  margin-top: 0.6rem;
}
.pubx .publications .links a.btn {
  font-family: var(--px-serif);
  font-size: 0.92rem;
  text-transform: lowercase;
  letter-spacing: 0.03em;
  color: var(--px-ink);
  border: 1px solid var(--px-rule);
  border-radius: 999px;
  padding: 0.05rem 0.85rem;
  margin: 0 0.3rem 0.35rem 0;
  transition: all 0.2s ease;
}
.pubx .publications .links a.btn:hover {
  color: var(--global-hover-text-color);
  background: var(--px-accent);
  border-color: var(--px-accent);
}
.pubx-empty {
  font-family: var(--px-display);
  font-style: italic;
  font-size: 1.4rem;
  text-align: center;
  color: var(--px-muted);
  padding: 3rem 0;
}
.pubx-empty[hidden] {
  display: none;
}

@media (max-width: 576px) {
  .pubx-toolbar {
    position: static;
  }
  .pubx-search {
    width: 100%;
  }
  .pubx .publications .abbr {
    align-items: flex-start;
    margin-bottom: 0.8rem;
  }
  .pubx .publications .abbr .badge {
    width: auto !important;
    white-space: nowrap;
    padding: 0.2rem 0.8rem;
  }
  .pubx .publications .abbr figure,
  .pubx .publications .abbr figure img {
    width: 100%;
  }
  .pubx-stat {
    min-width: 0;
    padding: 0.2rem 0.4rem;
  }
  .pubx-stat span {
    letter-spacing: 0.04em;
    font-size: 0.85rem;
  }
}

@media (prefers-reduced-motion: reduce) {
  .pubx * {
    transition: none !important;
  }
}
</style>

<div class="pubx">
  <header class="pubx-masthead">
    <div class="pubx-eyebrow">research</div>
    <h1 class="pubx-title">Publi<em>cations</em></h1>
    <p class="pubx-desc">In reverse chronological order. * denotes equal contribution. Also on <a href="https://scholar.google.com/citations?user={{ site.scholar_userid }}">Google Scholar</a>.</p>
    <div class="pubx-stats" aria-label="Publication statistics">
      <div class="pubx-stat"><b id="pubx-n-total">&ndash;</b><span>papers</span></div>
      <div class="pubx-stat"><b id="pubx-n-first">&ndash;</b><span>first-author</span></div>
      <div class="pubx-stat"><b id="pubx-n-venue">&ndash;</b><span>peer-reviewed</span></div>
    </div>
  </header>

  <div class="pubx-toolbar">
    <div class="pubx-chips" role="group" aria-label="Filter publications">
      <button type="button" data-filter="all" aria-pressed="true">all</button>
      <button type="button" data-filter="venue" aria-pressed="false">peer-reviewed</button>
      <button type="button" data-filter="preprint" aria-pressed="false">preprints</button>
      <button type="button" data-filter="first" aria-pressed="false">first-author</button>
    </div>
    <input class="pubx-search" type="search" placeholder="search titles, authors, venues…" aria-label="Search publications">
  </div>

  <div class="publications">

{% bibliography %}

  </div>
  <p class="pubx-empty" id="pubx-empty" hidden>No publications match.</p>
</div>

<script>
(function () {
  var root = document.querySelector(".pubx");
  if (!root) return;
  var items = Array.prototype.slice.call(root.querySelectorAll(".publications ol.bibliography > li"));

  // Classify each entry once.
  var nFirst = 0, nVenue = 0;
  items.forEach(function (li) {
    var badge = li.querySelector(".abbr .badge");
    var venue = badge ? badge.textContent.trim() : "";
    var isPre = /preprint|arxiv/i.test(venue) || venue === "";
    if (badge && isPre) badge.classList.add("is-preprint");
    var author = li.querySelector(".author");
    var first = false;
    if (author) {
      var firstEl = author.firstElementChild;
      first = !!(firstEl && firstEl.tagName === "EM" &&
        author.textContent.trim().indexOf(firstEl.textContent.trim()) === 0);
    }
    li.dataset.kind = isPre ? "preprint" : "venue";
    li.dataset.first = first ? "1" : "0";
    li.dataset.text = (li.textContent || "").replace(/\s+/g, " ").toLowerCase();
    if (first) nFirst++;
    if (!isPre) nVenue++;
  });

  var set = function (id, v) { var el = document.getElementById(id); if (el) el.textContent = v; };
  set("pubx-n-total", items.length);
  set("pubx-n-first", nFirst);
  set("pubx-n-venue", nVenue);

  var counts = { all: items.length, venue: nVenue, preprint: items.length - nVenue, first: nFirst };
  root.querySelectorAll(".pubx-chips button").forEach(function (b) {
    var s = document.createElement("span");
    s.className = "n";
    s.textContent = counts[b.dataset.filter];
    b.appendChild(s);
  });

  // Per-year counts on headings.
  var headings = Array.prototype.slice.call(root.querySelectorAll(".publications h2.bibliography"));
  function updateYearCounts() {
    headings.forEach(function (h) {
      var list = h.nextElementSibling;
      if (!list) return;
      var visible = list.querySelectorAll("li:not(.is-hidden)").length;
      var c = h.querySelector(".pubx-count");
      if (!c) { c = document.createElement("span"); c.className = "pubx-count"; h.appendChild(c); }
      c.textContent = visible + (visible === 1 ? " paper" : " papers");
      h.classList.toggle("is-hidden", visible === 0);
      list.classList.toggle("is-hidden", visible === 0);
    });
  }

  var filter = "all", query = "";
  function apply() {
    var shown = 0;
    items.forEach(function (li) {
      var ok = filter === "all" ||
        (filter === "first" ? li.dataset.first === "1" : li.dataset.kind === filter);
      if (ok && query) ok = li.dataset.text.indexOf(query) !== -1;
      li.classList.toggle("is-hidden", !ok);
      if (ok) shown++;
    });
    updateYearCounts();
    document.getElementById("pubx-empty").hidden = shown !== 0;
  }

  root.querySelectorAll(".pubx-chips button").forEach(function (b) {
    b.addEventListener("click", function () {
      filter = b.dataset.filter;
      root.querySelectorAll(".pubx-chips button").forEach(function (x) {
        x.setAttribute("aria-pressed", x === b ? "true" : "false");
      });
      apply();
    });
  });
  var search = root.querySelector(".pubx-search");
  search.addEventListener("input", function () {
    query = search.value.trim().toLowerCase();
    apply();
  });

  apply();
})();
</script>
