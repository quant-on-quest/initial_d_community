import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["source"];
  static values = {
    isCopied: { type: Boolean, default: false },
    resetButtonTime: { type: Number, default: 8 } // in seconds
  };

  connect() {
    console.log("CopyToClipboardController connected");
    this.resetTimer = null;
  }

  disconnect() {
    clearTimeout(this.resetTimer);
  }

  async copy() {
    try {
      await navigator.clipboard.writeText(this.sourceTarget.innerText);

      this.isCopiedValue = true;

      this.#scheduleTimerReset();
    } catch (error) {
      console.error("Failed to copy: ", error);
    }
  }

  // private

  #scheduleTimerReset() {
    if (this.resetTimer) { clearTimeout(this.resetTimer); }

    this.resetTimer = setTimeout(() => {
      this.isCopiedValue = false;
    }, this.#resetButtonTimeValue);
  }

  get #resetButtonTimeValue() {
    return this.resetButtonTimeValue * 1000;
  }
}
