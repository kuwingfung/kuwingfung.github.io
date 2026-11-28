---
layout: default
permalink: /publications/
title: Publications
description: publications in reversed chronological order.
nav: true
nav_order: 2
categories:
  - key: evaluation
    name: Evaluation and Interpretability
  - key: worldmodels
    name: World and Physical Reasoning
  - key: editing
    name: Controllable Editing
  - key: representation
    name: Representation Learning
---

<!-- _pages/publications.md -->


<style>
.pubx {
  --px-serif: "Roboto", sans-serif;
  --px-display: "Roboto", sans-serif;
  --px-rule: var(--global-divider-color);
  --px-ink: var(--global-text-color);
  --px-muted: var(--global-text-color-light);
  --px-accent: var(--global-theme-color);
  color: var(--px-ink);
}

/* ---------- masthead ---------- */
.pubx-masthead {
  text-align: center;
  padding: 1.5rem 0 1.72rem;
}
.pubx-eyebrow {
  font-family: var(--px-serif);
  text-transform: uppercase;
  letter-spacing: 0.12em;
  font-size: 0.74rem;
  color: var(--px-muted);
  margin-bottom: 0.4rem;
}
.pubx-title {
  font-family: var(--px-display);
  font-weight: 300;
  font-size: clamp(2.24rem, 7vw, 3.78rem);
  line-height: 1.02;
  margin: 0;
}
.pubx-title em {
  font-style: italic;
  font-weight: 300;
  color: var(--px-accent);
}
.pubx-desc {
  font-family: var(--px-serif);
  font-size: 0.99rem;
  color: var(--px-muted);
  margin: 0.6rem 0 0;
}
.pubx-desc a {
  color: var(--px-accent);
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
  background: var(--global-bg-color);
}
.pubx-row {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 0.6rem;
  width: 100%;
}
.pubx-row .pubx-search {
  margin-left: auto;
}
.pubx-label {
  font-family: var(--px-serif);
  text-transform: uppercase;
  letter-spacing: 0.12em;
  font-size: 0.72rem;
  color: var(--px-muted);
  width: 100%;
  flex: none;
  margin-bottom: -0.2rem;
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
  width: 17rem;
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
  font-weight: 300;
  font-size: 2rem;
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
  text-transform: uppercase;
  letter-spacing: 0.12em;
  font-size: 0.74rem;
  font-weight: 400;
  color: var(--px-muted);
}

/* ---------- theme tags on each paper ---------- */
.pubx-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 0.35rem;
  margin-top: 0.45rem;
}
.pubx-tag {
  font-family: var(--px-serif);
  font-size: 0.8rem;
  line-height: 1.5;
  color: var(--px-accent);
  background: color-mix(in srgb, var(--px-accent) 9%, transparent);
  border: 0;
  border-radius: 4px;
  padding: 0.05rem 0.5rem;
  cursor: pointer;
  transition: background-color 0.2s ease, color 0.2s ease;
}
.pubx-tag::before {
  content: "#";
  opacity: 0.6;
  margin-right: 0.1rem;
}
.pubx-tag:hover,
.pubx-tag.is-active {
  background: var(--px-accent);
  color: var(--global-hover-text-color);
}

/* ---------- entries ---------- */
.pubx .publications ol.bibliography li {
  border-radius: 10px;
  padding: 1.1rem 0.9rem;
  margin: 0.4rem -0.7.74rem;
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
  font-weight: 300;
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
  font-weight: 400;
  font-size: 1.25rem;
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
  font-weight: 300;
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
  font-size: 1.2rem;
  text-align: center;
  color: var(--px-muted);
  padding: 3rem 0;
}
.pubx-empty[hidden] {
  display: none;
}

@media (max-width: 576px) {
  .pubx-row .pubx-search {
    margin-left: 0;
    margin-top: 0.4rem;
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
    <p class="pubx-desc">In reverse chronological order; filter by theme or authorship below. * denotes equal contribution. Also on <a href="https://scholar.google.com/citations?user={{ site.scholar_userid }}">Google Scholar</a>.</p>
  </header>

  <div class="pubx-toolbar">
    <div class="pubx-row">
      <span class="pubx-label">theme</span>
      <div class="pubx-chips" role="group" aria-label="Filter by theme" data-group="theme">
        <button type="button" data-filter="all" aria-pressed="true">all</button>
        {% for cat in page.categories %}
          <button type="button" data-filter="{{ cat.key }}" data-name="{{ cat.name }}" aria-pressed="false">{{ cat.name | downcase }}</button>
        {% endfor %}
      </div>
    </div>
    <div class="pubx-row">
      <span class="pubx-label">authorship</span>
      <div class="pubx-chips" role="group" aria-label="Filter by authorship" data-group="role">
        <button type="button" data-filter="all" aria-pressed="true">all</button>
        <button type="button" data-filter="first" aria-pressed="false">first / co-first author</button>
        <button type="button" data-filter="last" aria-pressed="false">last author</button>
      </div>
      <input class="pubx-search" type="search" placeholder="search titles, authors, venues…" aria-label="Search publications">
    </div>
  </div>

  <div class="publications">
    {% bibliography --group_by year %}
  </div>
  <p class="pubx-empty" id="pubx-empty" hidden>No publications match.</p>
</div>

<script>
(function () {
  var root = document.querySelector(".pubx");
  if (!root) return;
  var items = Array.prototype.slice.call(root.querySelectorAll(".publications ol.bibliography > li"));
  var yearHeads = Array.prototype.slice.call(root.querySelectorAll(".publications h2.bibliography"));

  items.forEach(function (li) {
    var badge = li.querySelector(".abbr .badge");
    if (badge && /preprint|arxiv/i.test(badge.textContent)) badge.classList.add("is-preprint");
    var tagged = li.querySelector("[data-category]");
    li.dataset.cats = "," + (tagged ? tagged.getAttribute("data-category") : "").replace(/\s+/g, "") + ",";
    var roleEl = li.querySelector("[data-author-role]");
    li.dataset.roles = " " + (roleEl ? roleEl.getAttribute("data-author-role") : "") + " ";
    li.dataset.text = (li.textContent || "").replace(/\s+/g, " ").toLowerCase();
  });

  function roleMatches(li, role) {
    if (role === "all") return true;
    if (role === "first") return /\s(first|cofirst)\s/.test(li.dataset.roles);
    return li.dataset.roles.indexOf(" " + role + " ") !== -1;
  }

  // Theme names come from the theme buttons, so the front matter stays the single source.
  var themeNames = {};
  root.querySelectorAll('[data-group="theme"] button').forEach(function (b) {
    if (b.dataset.filter !== "all") themeNames[b.dataset.filter] = b.dataset.name || b.textContent.trim();
  });
  var themeOrder = Object.keys(themeNames);
  items.forEach(function (li) {
    var keys = themeOrder.filter(function (k) { return li.dataset.cats.indexOf("," + k + ",") !== -1; });
    if (!keys.length) return;
    var wrap = document.createElement("div");
    wrap.className = "pubx-tags";
    keys.forEach(function (k) {
      var t = document.createElement("button");
      t.type = "button";
      t.className = "pubx-tag";
      t.dataset.theme = k;
      t.textContent = themeNames[k];
      wrap.appendChild(t);
    });
    var anchor = li.querySelector(".links") || li.querySelector(".periodical:last-of-type");
    if (anchor) anchor.parentNode.insertBefore(wrap, anchor);
  });

  var filter = "all", role = "all", query = "";
  function setTheme(key) {
    filter = key;
    root.querySelectorAll('[data-group="theme"] button').forEach(function (x) {
      x.setAttribute("aria-pressed", x.dataset.filter === key ? "true" : "false");
    });
    root.querySelectorAll(".pubx-tag").forEach(function (t) {
      t.classList.toggle("is-active", t.dataset.theme === key);
    });
    apply();
  }
  root.addEventListener("click", function (e) {
    var t = e.target.closest(".pubx-tag");
    if (!t) return;
    setTheme(filter === t.dataset.theme ? "all" : t.dataset.theme);
    root.querySelector(".pubx-toolbar").scrollIntoView({ behavior: "smooth", block: "start" });
  });
  function apply() {
    var shown = 0;
    items.forEach(function (li) {
      var ok = (filter === "all" || li.dataset.cats.indexOf("," + filter + ",") !== -1) &&
        roleMatches(li, role) &&
        (!query || li.dataset.text.indexOf(query) !== -1);
      li.classList.toggle("is-hidden", !ok);
      if (ok) shown++;
    });
    // Hide year headings with no remaining papers.
    yearHeads.forEach(function (h) {
      var list = h.nextElementSibling;
      var any = list && list.querySelector("li:not(.is-hidden)");
      h.classList.toggle("is-hidden", !any);
      if (list) list.classList.toggle("is-hidden", !any);
    });
    document.getElementById("pubx-empty").hidden = shown !== 0;
  }

  root.querySelectorAll(".pubx-chips").forEach(function (group) {
    var buttons = group.querySelectorAll("button");
    buttons.forEach(function (b) {
      b.addEventListener("click", function () {
        if (group.dataset.group === "theme") return setTheme(b.dataset.filter);
        role = b.dataset.filter;
        buttons.forEach(function (x) { x.setAttribute("aria-pressed", x === b ? "true" : "false"); });
        apply();
      });
    });
  });
  var search = root.querySelector(".pubx-search");
  search.addEventListener("input", function () {
    query = search.value.trim().toLowerCase();
    apply();
  });
})();
</script>
