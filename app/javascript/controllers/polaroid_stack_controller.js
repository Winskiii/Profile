import { Controller } from "@hotwired/stimulus"

// Polaroid Stack -> Grid animation for Off the Clock.
// Starts with all frames gathered in a tilted center stack, then fans them out
// smoothly into their final 12-column grid positions when scrolled into view.
export default class extends Controller {
  static targets = ["grid", "card", "toggle"]

  static ANGLES = [-7, 5, -4, 6, -2, 8, -6, 3, -5]

  connect() {
    this.reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches
    this.isStacked = false
    this.hasAutoFanned = false

    if (this.reducedMotion || !this.hasGridTarget || this.cardTargets.length === 0) {
      if (this.hasToggleTarget) this.toggleTarget.hidden = true
      return
    }

    // Stack immediately while off-screen, then fan out when scrolled into view.
    this.stackImmediate()

    if ("IntersectionObserver" in window) {
      this.observer = new IntersectionObserver(
        (entries) => {
          entries.forEach((entry) => {
            if (entry.isIntersecting && !this.hasAutoFanned) {
              this.hasAutoFanned = true
              this.fanOut()
              this.observer.disconnect()
              this.observer = null
            }
          })
        },
        { threshold: 0.16, rootMargin: "0px 0px -60px 0px" }
      )
      this.observer.observe(this.gridTarget)
    } else {
      this.fanOut()
    }
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
      this.observer = null
    }
    this.clearTransforms()
  }

  toggle() {
    if (this.isStacked) {
      this.fanOut()
    } else {
      this.stackAnimated()
    }
  }

  stackImmediate() {
    this.applyStackTransforms(false)
    this.isStacked = true
    this.updateToggleLabel()
  }

  stackAnimated() {
    this.applyStackTransforms(true)
    this.isStacked = true
    this.updateToggleLabel()
  }

  fanOut() {
    this.gridTarget.classList.remove("frames--stacked")
    this.cardTargets.forEach((card, idx) => {
      card.style.transitionDelay = `${idx * 48}ms`
      card.style.transform = ""
      card.style.zIndex = ""
    })
    this.isStacked = false
    this.updateToggleLabel()

    // Clear transitionDelay after the spring settles so hover interactions stay snappy.
    window.setTimeout(() => {
      if (!this.isStacked) {
        this.cardTargets.forEach((card) => {
          card.style.transitionDelay = ""
        })
      }
    }, 900 + this.cardTargets.length * 48)
  }

  applyStackTransforms(animate) {
    const gridRect = this.gridTarget.getBoundingClientRect()
    const centerX = gridRect.left + gridRect.width / 2
    const centerY = gridRect.top + Math.min(gridRect.height * 0.42, 320)

    this.gridTarget.classList.add("frames--stacked")

    if (!animate) {
      this.gridTarget.classList.add("frames--no-transition")
    }

    this.cardTargets.forEach((card, idx) => {
      // Temporarily clear transform to measure true grid slot center.
      card.style.transform = "none"
      const rect = card.getBoundingClientRect()
      const dx = Math.round(centerX - (rect.left + rect.width / 2))
      const dy = Math.round(centerY - (rect.top + rect.height / 2))
      const angle = this.constructor.ANGLES[idx % this.constructor.ANGLES.length]

      card.style.transitionDelay = animate ? `${(this.cardTargets.length - 1 - idx) * 28}ms` : ""
      card.style.zIndex = String(this.cardTargets.length - idx)
      card.style.transform = `translate3d(${dx}px, ${dy}px, 0) rotate(${angle}deg) scale(0.84)`
    })

    if (!animate) {
      // Force reflow so subsequent fanOut transitions smoothly from the stacked state.
      void this.gridTarget.offsetHeight
      this.gridTarget.classList.remove("frames--no-transition")
    }
  }

  clearTransforms() {
    if (!this.hasGridTarget) return
    this.gridTarget.classList.remove("frames--stacked", "frames--no-transition")
    this.cardTargets.forEach((card) => {
      card.style.transform = ""
      card.style.transitionDelay = ""
      card.style.zIndex = ""
    })
  }

  updateToggleLabel() {
    if (!this.hasToggleTarget) return
    this.toggleTarget.textContent = this.isStacked ? "Fan out grid" : "Stack photos"
    this.toggleTarget.setAttribute("aria-pressed", String(this.isStacked))
  }
}
