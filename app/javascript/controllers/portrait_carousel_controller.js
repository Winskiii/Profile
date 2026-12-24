import { Controller } from "@hotwired/stimulus"

// Automated editorial cross-fade carousel for the Hero portrait frame.
export default class extends Controller {
  static targets = ["slide", "dot"]
  static values = { interval: { type: Number, default: 4500 } }

  connect() {
    this.index = 0
    this.paused = false
    this.reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches

    if (this.slideTargets.length > 1 && !this.reducedMotion) {
      this.start()
    }
  }

  disconnect() {
    this.stop()
  }

  pause() {
    this.paused = true
  }

  resume() {
    this.paused = false
  }

  select(event) {
    const idx = Number(event.params.index)
    if (Number.isNaN(idx) || idx === this.index) return
    this.show(idx)
    if (!this.reducedMotion) {
      this.restart()
    }
  }

  next() {
    if (this.paused || this.slideTargets.length <= 1) return
    this.show((this.index + 1) % this.slideTargets.length)
  }

  show(newIndex) {
    this.index = newIndex
    this.slideTargets.forEach((slide, i) => {
      const active = i === this.index
      slide.classList.toggle("is-active", active)
      slide.setAttribute("aria-hidden", String(!active))
    })
    this.dotTargets.forEach((dot, i) => {
      const active = i === this.index
      dot.classList.toggle("is-active", active)
      dot.setAttribute("aria-pressed", String(active))
    })
  }

  start() {
    this.stop()
    this.timer = window.setInterval(() => this.next(), this.intervalValue)
  }

  restart() {
    this.start()
  }

  stop() {
    if (this.timer) {
      window.clearInterval(this.timer)
      this.timer = null
    }
  }
}
