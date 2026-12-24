import { Controller } from "@hotwired/stimulus"

// Native on-site Cal.com booking modal.
// Lazy-loads the Cal.com embed iframe on first open with zero third-party JS.
export default class extends Controller {
  static targets = ["modal", "frame"]
  static values = { url: String }

  connect() {
    this.loaded = false
    this.boundKeydown = this.handleKeydown.bind(this)
    window.addEventListener("keydown", this.boundKeydown)
  }

  disconnect() {
    window.removeEventListener("keydown", this.boundKeydown)
    document.body.classList.remove("cal-open")
  }

  open(event) {
    if (event) event.preventDefault()
    if (!this.hasModalTarget) return

    if (!this.loaded && this.hasFrameTarget && this.urlValue) {
      const separator = this.urlValue.includes("?") ? "&" : "?"
      this.frameTarget.src = `${this.urlValue}${separator}embed=true&layout=month_view`
      this.loaded = true
    }

    this.modalTarget.hidden = false
    document.body.classList.add("cal-open")
  }

  close() {
    if (!this.hasModalTarget) return
    this.modalTarget.hidden = true
    document.body.classList.remove("cal-open")
  }

  backdropClick(event) {
    if (event.target === this.modalTarget) {
      this.close()
    }
  }

  handleKeydown(event) {
    if (event.key === "Escape" && this.hasModalTarget && !this.modalTarget.hidden) {
      event.preventDefault()
      this.close()
    }
  }
}
