import { Controller } from "@hotwired/stimulus"
import IMask from "imask"

// Máscara dd/mm/aaaa. O servidor confere se a data existe.
export default class extends Controller {
  connect() {
    this.mascara = IMask(this.element, { mask: "00/00/0000" })
  }

  disconnect() {
    this.mascara.destroy()
  }
}
