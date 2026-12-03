import { Controller } from "@hotwired/stimulus"

// "What brings you to the Playground?" — picking an intention shows where to go next
export default class extends Controller {
  static targets = ["card", "panel"]

  select(event) {
    const intent = event.currentTarget.dataset.intent
    this.cardTargets.forEach(card => card.setAttribute("aria-pressed", String(card.dataset.intent === intent)))
    this.panelTargets.forEach(panel => { panel.hidden = panel.dataset.intent !== intent })
  }
}
