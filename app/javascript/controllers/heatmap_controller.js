import { Controller } from "@hotwired/stimulus"

// Bklit UI-inspired interactive GitHub heatmap:
// - Floating dark-ink tooltip on cell hover/focus
// - Legend swatch hover highlights matching activity level and dims others
export default class extends Controller {
  static targets = ["tooltip", "cell", "legend"]

  showTooltip(event) {
    if (!this.hasTooltipTarget) return
    const cell = event.currentTarget
    const label = cell.dataset.label
    if (!label) return

    this.tooltipTarget.textContent = label
    this.tooltipTarget.hidden = false

    const hostRect = this.element.getBoundingClientRect()
    const cellRect = cell.getBoundingClientRect()
    const left = cellRect.left - hostRect.left + cellRect.width / 2
    const top = cellRect.top - hostRect.top - 8

    this.tooltipTarget.style.left = `${Math.round(left)}px`
    this.tooltipTarget.style.top = `${Math.round(top)}px`
  }

  hideTooltip() {
    if (!this.hasTooltipTarget) return
    this.tooltipTarget.hidden = true
  }

  highlightLevel(event) {
    const level = event.currentTarget.dataset.level
    this.element.classList.add("heatmap--filtering")
    this.cellTargets.forEach((cell) => {
      cell.classList.toggle("is-highlighted", cell.dataset.level === level)
    })
  }

  clearHighlight() {
    this.element.classList.remove("heatmap--filtering")
    this.cellTargets.forEach((cell) => {
      cell.classList.remove("is-highlighted")
    })
  }
}
