import { Controller } from "@hotwired/stimulus"

// Gentle one-shot reveal (opacity + 8px translate, 260ms).
// Leaves above-the-fold elements visible and respects prefers-reduced-motion.
export default class extends Controller {
  connect() {
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return
    if (!("IntersectionObserver" in window)) return

    const rect = this.element.getBoundingClientRect()
    if (rect.top < window.innerHeight * 0.96) return

    this.element.classList.add("reveal-pending")
    this.observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            this.reveal()
          }
        })
      },
      { threshold: 0.04, rootMargin: "0px 0px -24px 0px" }
    )
    this.observer.observe(this.element)
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
      this.observer = null
    }
    this.element.classList.remove("reveal-pending")
  }

  reveal() {
    this.element.classList.remove("reveal-pending")
    this.element.classList.add("reveal-in")
    if (this.observer) {
      this.observer.disconnect()
      this.observer = null
    }
  }
}
