import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    // Check if 'marked' is available globally (set in layout)
    if (window.marked) {
      this.render()
    } else {
      // Fallback if marked isn't loaded yet (rare race condition)
      setTimeout(() => this.render(), 100)
    }
  }

  render() {
    // Parse the raw text content of the div and set it as HTML
    // DOMPurify is recommended here for security, but for a local tool, raw marked is okay.
    this.element.innerHTML = window.marked.parse(this.element.innerText)
  }
}