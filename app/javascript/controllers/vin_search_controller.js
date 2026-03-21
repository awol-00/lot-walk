import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]
  static values = { auditId: Number }

  search() {
    const query = this.inputTarget.value.trim()
    if (query.length < 3) {
      document.getElementById("search-results").innerHTML = `
        <div class="text-center py-8 text-neutral-600">
          <p class="text-sm">Enter the last 6 digits of a VIN to find a vehicle</p>
        </div>
      `
      return
    }

    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => {
      fetch(`/audits/${this.auditIdValue}/audit_vehicles/search?q=${encodeURIComponent(query)}`, {
        headers: {
          "Accept": "text/vnd.turbo-stream.html",
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
        }
      })
      .then(response => response.text())
      .then(html => {
        Turbo.renderStreamMessage(html)
      })
    }, 150)
  }
}
