import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["notes"]

  toggle(event) {
    if (event.target.value === "yes") {
      this.notesTarget.classList.remove("hidden")
    } else {
      this.notesTarget.classList.add("hidden")
    }
  }
}
