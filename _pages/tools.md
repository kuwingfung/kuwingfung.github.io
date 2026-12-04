---
layout: default
permalink: /tools/
title: Tools
description: Small things I built and use.
nav: true
nav_order: 4
---

<h1 class="sr-only">Tools</h1>

<div class="tools-list">
  <a class="tool-card" href="{{ '/tools/poster-stand/' | relative_url }}">
    <img src="{{ '/assets/img/posters/theoremexplainagent-thumb.jpg' | relative_url }}" alt="" loading="lazy" width="360" height="509">
    <div class="tool-body">
      <h2 class="tool-name">Poster Stand</h2>
      <p class="tool-desc">Put academic posters on 3D stands, arrange them as a small poster session, and export a video walking past them. Use my posters or your own PDFs and images. Everything happens in your browser.</p>
    </div>
  </a>
</div>

<style>
  .tools-list { display: grid; gap: 1rem; margin-top: 1rem; }
  .tool-card {
    display: flex; gap: 1.1rem; align-items: center;
    padding: 1rem; border: 1px solid var(--global-divider-color); border-radius: .5rem;
    color: var(--global-text-color); text-decoration: none !important;
    transition: border-color .2s, box-shadow .2s;
  }
  .tool-card:hover { border-color: var(--global-theme-color); box-shadow: 0 4px 18px rgba(0,0,0,.08); }
  .tool-card img { width: 96px; height: auto; border-radius: .25rem; flex: none; box-shadow: 0 2px 8px rgba(0,0,0,.15); }
  .tool-name { font-size: 1.15rem; margin: 0 0 .3rem; color: var(--global-text-color); }
  .tool-card:hover .tool-name { color: var(--global-theme-color); }
  .tool-desc { margin: 0; color: var(--global-text-color-light); font-size: .95rem; line-height: 1.5; }
  @media (max-width: 480px) { .tool-card img { width: 72px; } }
</style>
