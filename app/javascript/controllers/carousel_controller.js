import { Controller } from "@hotwired/stimulus"

// Smoothly decelerates any CSS-animated carousel (horizontal or vertical)
// to a gentle stop on hover/pause, and eases smoothly back to full speed on leave.
export default class extends Controller {
  static targets = ["track", "toggle"]

  connect() {
    this.manualPaused = false
    this.hovering = false
    this.rafId = null
  }

  disconnect() {
    this.cancelRamp()
  }

  slowDown() {
    this.hovering = true
    this.rampTo(0, 620)
  }

  speedUp() {
    this.hovering = false
    if (!this.manualPaused) {
      this.rampTo(1, 480)
    }
  }

  toggle() {
    this.manualPaused = !this.manualPaused
    if (this.hasToggleTarget) {
      this.toggleTarget.setAttribute("aria-pressed", String(this.manualPaused))
      this.toggleTarget.textContent = this.manualPaused ? "Resume reel" : "Pause reel"
    }
    this.rampTo(this.manualPaused ? 0 : 1, this.manualPaused ? 620 : 480)
  }

  rampTo(targetRate, durationMs) {
    if (!this.hasTrackTarget) return
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return

    const animations = this.trackTarget.getAnimations ? this.trackTarget.getAnimations() : []
    if (animations.length === 0) {
      this.trackTarget.classList.toggle("is-paused", targetRate === 0)
      return
    }

    this.cancelRamp()
    const anim = animations[0]
    const startRate = typeof anim.playbackRate === "number" ? anim.playbackRate : 1
    if (Math.abs(startRate - targetRate) < 0.005) {
      anim.playbackRate = targetRate
      return
    }

    const startTime = performance.now()
    const step = (now) => {
      const progress = Math.min((now - startTime) / durationMs, 1)
      // Cubic ease-out for a natural flywheel deceleration / acceleration.
      const eased = 1 - Math.pow(1 - progress, 3)
      anim.playbackRate = startRate + (targetRate - startRate) * eased

      if (progress < 1) {
        this.rafId = window.requestAnimationFrame(step)
      } else {
        anim.playbackRate = targetRate
        this.rafId = null
      }
    }

    this.rafId = window.requestAnimationFrame(step)
  }

  cancelRamp() {
    if (this.rafId !== null) {
      window.cancelAnimationFrame(this.rafId)
      this.rafId = null
    }
  }
}
