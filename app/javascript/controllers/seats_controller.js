// app/javascript/controllers/seats_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["list", "total", "summary"]

  connect() {
    this.checkboxes = this.element.querySelectorAll("input.seat-checkbox")
    this.checkboxes.forEach(cb =>
      cb.addEventListener("change", () => this.updateSummary())
    )

    this.updateSummary()
  }

  updateSummary() {
    const selected = Array.from(this.checkboxes).filter(cb => cb.checked)

    let total = 0
    this.listTarget.innerHTML = ""
    this.summaryTarget.classList.toggle("d-none", selected.length === 0)

    selected.forEach(cb => {
      const price = parseFloat(cb.dataset.price || 0)
      const label = this.element.querySelector(`label[for='${cb.id}']`)
      const seatNumber = label?.textContent.trim() || "?"

      total += price

      const li = document.createElement("li")
      li.textContent = `Seat ${seatNumber} — ${price} $`
      this.listTarget.appendChild(li)
    })

    this.totalTarget.textContent = total
  }
}
