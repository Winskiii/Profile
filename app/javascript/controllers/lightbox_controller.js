import { Controller } from "@hotwired/stimulus"

// Full-screen editorial lightbox for Off the Clock and Education/Organisation carousels.
export default class extends Controller {
  static targets = ["modal", "image", "counter", "caption", "link", "prev", "next"]

  connect() {
    this.items = []
    this.index = 0
    this.boundKeydown = this.handleKeydown.bind(this)
    window.addEventListener("keydown", this.boundKeydown)
  }

  disconnect() {
    window.removeEventListener("keydown", this.boundKeydown)
    document.body.classList.remove("lightbox-open")
  }

  open(event) {
    if (event.type === "keydown") {
      if (event.key !== "Enter" && event.key !== " ") return
      event.preventDefault()
    } else {
      event.preventDefault()
    }

    const trigger = event.currentTarget
    const group = trigger.dataset.lightboxGroup
    const targetIdx = Number(trigger.dataset.lightboxIndex || 0)

    this.items = this.collectGroup(group, trigger)
    this.index = Math.max(0, this.items.findIndex((item) => item.index === targetIdx))

    this.renderCurrent()
    this.modalTarget.hidden = false
    document.body.classList.add("lightbox-open")
  }

  close() {
    if (!this.hasModalTarget) return
    this.modalTarget.hidden = true
    document.body.classList.remove("lightbox-open")
  }

  backdropClick(event) {
    if (event.target === this.modalTarget) {
      this.close()
    }
  }

  prev() {
    if (this.items.length <= 1) return
    this.index = (this.index - 1 + this.items.length) % this.items.length
    this.renderCurrent()
  }

  next() {
    if (this.items.length <= 1) return
    this.index = (this.index + 1) % this.items.length
    this.renderCurrent()
  }

  handleKeydown(event) {
    if (!this.hasModalTarget || this.modalTarget.hidden) return
    if (event.key === "Escape") {
      event.preventDefault()
      this.close()
    } else if (event.key === "ArrowLeft") {
      event.preventDefault()
      this.prev()
    } else if (event.key === "ArrowRight") {
      event.preventDefault()
      this.next()
    }
  }

  collectGroup(group, fallbackTrigger) {
    if (!group) {
      return [this.extractItem(fallbackTrigger)]
    }

    const seen = new Set()
    const nodes = document.querySelectorAll(`[data-lightbox-group="${CSS.escape(group)}"]`)
    const list = []

    nodes.forEach((node) => {
      const idx = Number(node.dataset.lightboxIndex || 0)
      if (seen.has(idx)) return
      seen.add(idx)
      list.push(this.extractItem(node))
    })

    return list.sort((a, b) => a.index - b.index)
  }

  extractItem(node) {
    return {
      index: Number(node.dataset.lightboxIndex || 0),
      src: node.dataset.lightboxSrc || "",
      caption: node.dataset.lightboxCaption || "",
      url: node.dataset.lightboxUrl || ""
    }
  }

  renderCurrent() {
    const item = this.items[this.index]
    if (!item) return

    this.imageTarget.src = item.src
    this.imageTarget.alt = item.caption || `Image ${this.index + 1}`

    if (this.hasCounterTarget) {
      const current = String(this.index + 1).padStart(2, "0")
      const total = String(this.items.length).padStart(2, "0")
      this.counterTarget.textContent = `${current} / ${total}`
    }

    if (this.hasCaptionTarget) {
      this.captionTarget.textContent = item.caption
      this.captionTarget.hidden = !item.caption
    }

    if (this.hasLinkTarget) {
      if (item.url) {
        this.linkTarget.href = item.url
        this.linkTarget.hidden = false
      } else {
        this.linkTarget.hidden = true
      }
    }

    const multi = this.items.length > 1
    if (this.hasPrevTarget) this.prevTarget.hidden = !multi
    if (this.hasNextTarget) this.nextTarget.hidden = !multi
  }
}
