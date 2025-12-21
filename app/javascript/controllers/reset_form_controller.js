import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]

  clear() {
    // Small timeout ensures the form submission grabs the value before we clear it
    setTimeout(() => {
      this.element.reset()
      // If we have an explicit input target, focus it back (optional but good UX)
      if (this.hasInputTarget) {
        this.inputTarget.focus()
      }
    }, 10)
  }
}