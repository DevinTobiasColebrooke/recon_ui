import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["indicator", "scroller"]

  show() {
    this.indicatorTarget.classList.remove("hidden")
    this.scrollToBottom()
  }

  hide() {
    this.indicatorTarget.classList.add("hidden")
  }

  scrollToBottom() {
    // Access the scrolling container (the parent of the messages)
    // We assume the scroller is the data-loader-scroller-outlet or we just look up
    const scrollContainer = document.getElementById("messages")
    if (scrollContainer) {
      scrollContainer.scrollTop = scrollContainer.scrollHeight
    }
  }
}