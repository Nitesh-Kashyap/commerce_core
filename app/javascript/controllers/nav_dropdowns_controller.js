import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["dropdown"]

  connect() {
    this.outsideClickHandler = this.handleOutsideClick.bind(this)
    document.addEventListener("click", this.outsideClickHandler)
  }

  disconnect() {
    document.removeEventListener("click", this.outsideClickHandler)
  }

  handleToggle(event) {
    const opened = event.currentTarget
    if (!opened.open) return

    this.dropdownTargets.forEach((dropdown) => {
      if (dropdown !== opened) dropdown.open = false
    })
  }

  handleOutsideClick(event) {
    if (this.element.contains(event.target)) return

    this.dropdownTargets.forEach((dropdown) => {
      dropdown.open = false
    })
  }
}
