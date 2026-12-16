import { Controller } from "@hotwired/stimulus"

// Cmd+K / Ctrl+K quick-jump command menu.
export default class extends Controller {
  static targets = ["modal", "input", "item", "empty", "shortcut", "copyLabel"]
  static values = { email: String }

  connect() {
    this.selectedIndex = 0
    this.boundGlobalKey = this.handleGlobalKey.bind(this)
    window.addEventListener("keydown", this.boundGlobalKey)

    const isMac = /Mac|iPhone|iPad|iPod/i.test(navigator.platform || navigator.userAgent)
    this.shortcutTargets.forEach((el) => {
      el.textContent = isMac ? "⌘K" : "Ctrl K"
    })
  }

  disconnect() {
    window.removeEventListener("keydown", this.boundGlobalKey)
    document.body.classList.remove("cmd-open")
  }

  handleGlobalKey(event) {
    if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k") {
      event.preventDefault()
      if (this.isOpen()) {
        this.close()
      } else {
        this.open()
      }
      return
    }

    if (!this.isOpen()) return

    if (event.key === "Escape") {
      event.preventDefault()
      this.close()
    } else if (event.key === "ArrowDown") {
      event.preventDefault()
      this.moveSelection(1)
    } else if (event.key === "ArrowUp") {
      event.preventDefault()
      this.moveSelection(-1)
    } else if (event.key === "Enter") {
      const visible = this.visibleItems()
      const current = visible[this.selectedIndex]
      if (current) {
        event.preventDefault()
        current.click()
      }
    }
  }

  isOpen() {
    return this.hasModalTarget && !this.modalTarget.hidden
  }

  open() {
    if (!this.hasModalTarget) return
    this.modalTarget.hidden = false
    document.body.classList.add("cmd-open")
    if (this.hasInputTarget) {
      this.inputTarget.value = ""
      this.filter()
      window.requestAnimationFrame(() => this.inputTarget.focus())
    }
  }

  close() {
    if (!this.hasModalTarget) return
    this.modalTarget.hidden = true
    document.body.classList.remove("cmd-open")
  }

  backdropClick(event) {
    if (event.target === this.modalTarget) {
      this.close()
    }
  }

  filter() {
    const query = this.hasInputTarget ? this.inputTarget.value.trim().toLowerCase() : ""
    let visibleCount = 0

    this.itemTargets.forEach((item) => {
      const haystack = (item.dataset.keywords || item.textContent || "").toLowerCase()
      const matches = query === "" || haystack.includes(query)
      item.hidden = !matches
      if (matches) visibleCount += 1
    })

    if (this.hasEmptyTarget) {
      this.emptyTarget.hidden = visibleCount > 0
    }

    this.selectedIndex = 0
    this.highlightSelection()
  }

  moveSelection(delta) {
    const visible = this.visibleItems()
    if (visible.length === 0) return
    this.selectedIndex = (this.selectedIndex + delta + visible.length) % visible.length
    this.highlightSelection()
    visible[this.selectedIndex].scrollIntoView({ block: "nearest" })
  }

  visibleItems() {
    return this.itemTargets.filter((item) => !item.hidden)
  }

  highlightSelection() {
    const visible = this.visibleItems()
    this.itemTargets.forEach((item) => item.classList.remove("is-selected"))
    if (visible[this.selectedIndex]) {
      visible[this.selectedIndex].classList.add("is-selected")
    }
  }

  async copyEmail(event) {
    event.preventDefault()
    const email = this.emailValue
    try {
      await navigator.clipboard.writeText(email)
      if (this.hasCopyLabelTarget) {
        this.copyLabelTarget.textContent = "Copied!"
        window.setTimeout(() => {
          this.copyLabelTarget.textContent = email
          this.close()
        }, 900)
      } else {
        this.close()
      }
    } catch {
      window.location.href = `mailto:${email}`
      this.close()
    }
  }
}
