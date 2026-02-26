import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    autoplay: Boolean,
    interval: { type: Number, default: 2000 }
  }

  static targets = ["mainImage", "mainLink", "thumbnail"]

  connect() {
    this.currentIndex = 0
    this.show(0)
    this.startAutoplay()
  }

  disconnect() {
    this.stopAutoplay()
  }

  select(event) {
    this.stopAutoplay()
    const { index, src } = event.params
    const nextIndex = Number(index)
    this.currentIndex = Number.isNaN(nextIndex) ? 0 : nextIndex
    this.show(this.currentIndex, src)
  }

  pause() {
    this.stopAutoplay()
  }

  show(index, explicitSrc = null) {
    const safeIndex = (index + this.thumbnailTargets.length) % this.thumbnailTargets.length
    this.currentIndex = safeIndex
    const activeThumb = this.thumbnailTargets[safeIndex]
    const src = explicitSrc || activeThumb?.dataset?.productGallerySrcParam

    if (this.hasMainImageTarget && src) this.mainImageTarget.src = src
    if (this.hasMainLinkTarget && src) this.mainLinkTarget.href = src

    this.thumbnailTargets.forEach((thumb, currentIndex) => {
      thumb.classList.toggle("is-active", currentIndex === safeIndex)
    })
  }

  startAutoplay() {
    if (!this.autoplayValue || this.thumbnailTargets.length <= 1) return

    this.timer = setInterval(() => {
      this.show(this.currentIndex + 1)
    }, this.intervalValue)
  }

  stopAutoplay() {
    if (!this.timer) return
    clearInterval(this.timer)
    this.timer = null
  }
}
