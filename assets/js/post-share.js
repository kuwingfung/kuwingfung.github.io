(() => {
  const button = document.getElementById("post-share-more");
  const address = document.getElementById("post-share-address");
  const status = document.getElementById("post-share-status");
  const shareData = { title: button.dataset.shareTitle, url: address.value };
  const canShare = typeof navigator.share === "function" && (typeof navigator.canShare !== "function" || navigator.canShare(shareData));

  if (!canShare) button.querySelector("span").textContent = button.dataset.copyLabel;
  button.hidden = false;

  button.addEventListener("click", async () => {
    status.textContent = "";
    if (canShare) {
      try {
        await navigator.share(shareData);
        return;
      } catch (error) {
        if (error.name === "AbortError") return;
      }
    }

    if (navigator.clipboard) {
      try {
        await navigator.clipboard.writeText(address.value);
        status.textContent = button.dataset.copiedLabel;
        return;
      } catch (error) {
        // Expose the link for manual copying if clipboard access fails.
      }
    }
    address.hidden = false;
    address.focus();
    address.select();
  });
})();
