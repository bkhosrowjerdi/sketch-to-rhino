const message = document.getElementById("codex-install-message");
const copyButton = document.getElementById("copy-codex-install");
const status = document.getElementById("copy-codex-status");

if (message && copyButton && status) {
  copyButton.hidden = false;
  copyButton.addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(message.value.trim());
      status.textContent = "Copied. Paste it into a local Codex chat.";
    } catch {
      message.focus();
      message.select();
      status.textContent = "Use Ctrl+C to copy the selected message.";
    }
  });
}
