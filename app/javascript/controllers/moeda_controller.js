import { Controller } from "@hotwired/stimulus"
import IMask from "imask"

// Formata o campo como dinheiro: 1.234,56
export default class extends Controller {
  connect() {
    this.mascara = IMask(this.element, {
      mask: Number,
      scale: 2,
      thousandsSeparator: ".",
      radix: ",",
      mapToRadix: [],
      padFractionalZeros: true,
      min: 0,
      max: 9999999999.99
    })
  }

  disconnect() {
    this.mascara.destroy()
  }
}
