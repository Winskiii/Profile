import { Controller } from "@hotwired/stimulus"

// Controls the slim mobile navigation drawer.
export default class extends Controller {
  static targets = ["panel", "toggle"]

  connect() {
    this.boundKeydown = this.handleKeydown.bind(this)
    window.addEventListener("keydown", this.boundKeydown)
  }

  disconnect() {
    window.removeEventListener("keydown", this.boundKeydown)
  }

  toggle() {
    const isOpen = !this.panelTarget.hidden
    this.setOpen(!isOpen)
  }

  close() {
    this.setOpen(false)
  }

  handleKeydown(event) {
    if (event.key === "Escape" && !this.panelTarget.hidden) {
      this.setOpen(false)
      this.toggleTarget.focus()
    }
  }

  setOpen(open) {
    this.panelTarget.hidden = !open
    this.toggleTarget.setAttribute("aria-expanded", String(open))
    this.toggleTarget.textContent = open ? "Close" : "Menu"
  }
}
