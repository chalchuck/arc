import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["fileInput", "form", "button"];

  connect() {
    this.formTarget.addEventListener(
      "turbo:submit-end",
      this.resetButton.bind(this),
    );
  }

  disconnect() {
    this.formTarget.removeEventListener(
      "turbo:submit-end",
      this.resetButton.bind(this),
    );
  }

  triggerUpload(event) {
    event.preventDefault();
    this.fileInputTarget.click();
  }

  fileSelected() {
    if (this.fileInputTarget.files.length > 0) {
      this.showLoading();
      this.formTarget.requestSubmit();
    }
  }

  showLoading() {
    this.buttonTarget.disabled = true;
    this.buttonTarget.textContent = "Uploading...";
  }

  resetButton() {
    this.buttonTarget.disabled = false;
    this.buttonTarget.textContent = "Choose CSV File";
    this.fileInputTarget.value = ""; // Clear the file input for re-upload
  }
}
