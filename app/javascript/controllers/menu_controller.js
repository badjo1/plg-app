import { Controller } from "@hotwired/stimulus"

// Opens and closes the mobile navigation
export default class extends Controller {
  static targets = ["button", "menu", "open", "close"]

  toggle() {
    const expanded = this.buttonTarget.getAttribute("aria-expanded") === "true"
    this.buttonTarget.setAttribute("aria-expanded", String(!expanded))
    this.menuTarget.classList.toggle("hidden", expanded)
    this.openTarget.classList.toggle("hidden", !expanded)
    this.closeTarget.classList.toggle("hidden", expanded)
  }
}
