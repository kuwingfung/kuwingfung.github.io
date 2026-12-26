async function showPostViewCount() {
  const counter = document.getElementById("post-view-count");
  const article = new URL(counter.dataset.articleUrl);
  if (article.origin !== window.location.origin) return;

  try {
    const response = await fetch("https://events.vercount.one/api/v2/log", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ url: article.href, isNewUv: false }),
      referrerPolicy: "no-referrer",
    });
    if (!response.ok) return;

    const { status, data } = await response.json();
    const views = data && data.page_pv;
    if (status !== "success" || !Number.isSafeInteger(views) || views < 0) return;

    const label = counter.querySelector("[data-view-count-label]");
    const total = views.toLocaleString(label.lang);
    label.textContent = label.lang.startsWith("zh") ? `${total} 次閱讀` : `${total} ${views === 1 ? "view" : "views"}`;
    counter.hidden = false;
  } catch (error) {
    // Keep the count hidden if the service is unavailable.
  }
}

showPostViewCount();
