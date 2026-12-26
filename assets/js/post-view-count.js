async function recordBlogView(articleUrl) {
  try {
    const response = await fetch("https://events.vercount.one/api/v2/log", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ url: articleUrl, isNewUv: false }),
      referrerPolicy: "no-referrer",
    });
    if (!response.ok) return null;
    const { status, data } = await response.json();
    const views = data && data.page_pv;
    return status === "success" && Number.isSafeInteger(views) && views >= 0 ? views : null;
  } catch (error) {
    return null;
  }
}

async function showPostViewCount() {
  const counter = document.getElementById("post-view-count");
  const article = new URL(counter.dataset.articleUrl);
  if (article.origin !== window.location.origin) return;

  const label = counter.querySelector("[data-view-count-label]");
  const chinese = label.lang.startsWith("zh");
  const blogViews = await recordBlogView(article.href);
  if (blogViews === null) return;

  const snapshot = JSON.parse(counter.dataset.threadsViews || "null");
  const threadsViews = Number.isSafeInteger(snapshot) && snapshot >= 0 ? snapshot : 0;
  const total = blogViews + threadsViews;
  const formatted = total.toLocaleString(label.lang);
  label.textContent = chinese ? `${formatted} 次閱讀` : `${formatted} ${total === 1 ? "view" : "views"}`;
  counter.hidden = false;
}

showPostViewCount();
