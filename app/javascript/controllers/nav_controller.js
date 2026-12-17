import { Controller } from "@hotwired/stimulus"

// Manages the editorial top bar:
// 1. Mobile drawer toggle + Escape close
// 2. Morph into a centered floating pill on scroll
// 3. Sliding active indicator (scroll-spy) across home sections
export default class extends Controller {
  static targets = ["panel", "toggle", "links", "link", "indicator"]

  connect() {
    this.activeHref = null
    this.boundKeydown = this.handleKeydown.bind(this)
    this.boundScroll = this.handleScroll.bind(this)
    this.boundResize = this.positionIndicator.bind(this)

    window.addEventListener("keydown", this.boundKeydown)
    window.addEventListener("scroll", this.boundScroll, { passive: true })
    window.addEventListener("resize", this.boundResize, { passive: true })

    this.handleScroll()
    this.setupScrollSpy()
  }

  disconnect() {
    window.removeEventListener("keydown", this.boundKeydown)
    window.removeEventListener("scroll", this.boundScroll)
    window.removeEventListener("resize", this.boundResize)
    if (this.observer) {
      this.observer.disconnect()
      this.observer = null
    }
  }

  toggle() {
    const isOpen = !this.panelTarget.hidden
    this.setOpen(!isOpen)
  }

  close() {
    this.setOpen(false)
  }

  handleKeydown(event) {
    if (event.key === "Escape" && this.hasPanelTarget && !this.panelTarget.hidden) {
      this.setOpen(false)
      this.toggleTarget.focus()
    }
  }

  setOpen(open) {
    if (!this.hasPanelTarget || !this.hasToggleTarget) return
    this.panelTarget.hidden = !open
    this.element.classList.toggle("site-nav--open", open)
    this.toggleTarget.setAttribute("aria-expanded", String(open))
    this.toggleTarget.textContent = open ? "Close" : "Menu"
  }

  handleScroll() {
    const scrolled = window.scrollY > 48
    const changed = this.element.classList.toggle("site-nav--scrolled", scrolled)
    if (changed) {
      window.setTimeout(() => this.positionIndicator(), 320)
    }

    if (window.scrollY < 160 && this.activeHref !== null) {
      this.setActiveLink(null)
    }

    const bar = document.getElementById("scroll-progress")
    if (bar) {
      const maxScroll = document.documentElement.scrollHeight - window.innerHeight
      const ratio = maxScroll > 0 ? Math.min(Math.max(window.scrollY / maxScroll, 0), 1) : 0
      bar.style.transform = `scaleX(${ratio})`
    }
  }

  setupScrollSpy() {
    if (!this.hasIndicatorTarget || !("IntersectionObserver" in window)) return

    const trackedIds = this.linkTargets
      .map((link) => link.dataset.section)
      .filter(Boolean)

    const sections = trackedIds
      .map((id) => document.getElementById(id))
      .filter(Boolean)

    if (sections.length === 0) return

    this.visibleSections = new Map()

    this.observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            this.visibleSections.set(entry.target.id, entry.intersectionRatio)
          } else {
            this.visibleSections.delete(entry.target.id)
          }
        })

        if (window.scrollY < 160) {
          this.setActiveLink(null)
          return
        }

        // Pick the visible section closest to the top of the viewport.
        let bestId = null
        let bestTop = Infinity
        this.visibleSections.forEach((_ratio, id) => {
          const el = document.getElementById(id)
          if (!el) return
          const top = Math.abs(el.getBoundingClientRect().top - 120)
          if (top < bestTop) {
            bestTop = top
            bestId = id
          }
        })

        if (bestId) {
          this.setActiveLink(bestId)
        }
      },
      { rootMargin: "-22% 0px -55% 0px", threshold: [0, 0.15, 0.4, 0.7] }
    )

    sections.forEach((section) => this.observer.observe(section))
  }

  setActiveLink(sectionId) {
    this.activeHref = sectionId
    this.linkTargets.forEach((link) => {
      const isMatch = sectionId !== null && link.dataset.section === sectionId
      link.classList.toggle("is-active", isMatch)
      if (isMatch) {
        link.setAttribute("aria-current", "true")
      } else {
        link.removeAttribute("aria-current")
      }
    })
    this.positionIndicator()
  }

  positionIndicator() {
    if (!this.hasIndicatorTarget || !this.hasLinksTarget) return
    const active = this.linkTargets.find((link) => link.classList.contains("is-active"))
    if (!active) {
      this.indicatorTarget.classList.remove("is-visible")
      return
    }

    const left = active.offsetLeft
    const width = active.offsetWidth
    this.indicatorTarget.style.transform = `translate3d(${left}px, 0, 0)`
    this.indicatorTarget.style.width = `${width}px`
    this.indicatorTarget.classList.add("is-visible")
  }
}
