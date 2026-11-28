// Fill in GitHub star counts for paper badges (data from shields.io's cached JSON endpoint).
(function () {
  var nodes = document.querySelectorAll("[data-gh-stars]");
  if (!nodes.length || !window.fetch) return;
  var byRepo = {};
  nodes.forEach(function (el) {
    var repo = el.getAttribute("data-gh-stars");
    (byRepo[repo] = byRepo[repo] || []).push(el);
  });
  Object.keys(byRepo).forEach(function (repo) {
    fetch("https://img.shields.io/github/stars/" + repo + ".json")
      .then(function (r) { return r.ok ? r.json() : null; })
      .then(function (d) {
        var v = d && d.value;
        if (!v || !/^[\d.,]+[kKmM]?$/.test(v)) return;
        byRepo[repo].forEach(function (el) {
          el.querySelector(".pb-n").textContent = v;
          el.hidden = false;
        });
      })
      .catch(function () {});
  });
})();
