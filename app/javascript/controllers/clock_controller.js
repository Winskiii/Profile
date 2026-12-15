import { Controller } from "@hotwired/stimulus"

// Subtle live local-time indicator ("Central Java, ID, 14:32 WIB").
export default class extends Controller {
  static targets = ["time"]
  static values = {
    zone: { type: String, default: "Asia/Jakarta" },
    label: { type: String, default: "WIB" }
  }

  connect() {
    this.formatter = new Intl.DateTimeFormat("en-GB", {
      timeZone: this.zoneValue,
      hour: "2-digit",
      minute: "2-digit",
      hour12: false
    })
    this.update()
    this.timer = window.setInterval(() => this.update(), 15_000)
  }

  disconnect() {
    if (this.timer) {
      window.clearInterval(this.timer)
      this.timer = null
    }
  }

  update() {
    const formatted = `${this.formatter.format(new Date())} ${this.labelValue}`
    this.timeTargets.forEach((el) => {
      el.textContent = formatted
    })
  }
}
