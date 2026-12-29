import { Controller } from "@hotwired/stimulus"
import TomSelect from "tom-select"

// Mesmas cores da tabela de lançamentos, conforme o data-tipo da opção.
const CORES = { entrada: "text-green", saida: "text-red" }

const opcao = (dados, escapar) => `<div class="${CORES[dados.tipo] || ""}">${escapar(dados.text)}</div>`

// Lista de seleção com busca.
export default class extends Controller {
  connect() {
    this.selecao = new TomSelect(this.element, {
      render: {
        option: opcao,
        item: opcao,
        no_results: () => '<div class="no-results">Nada encontrado</div>'
      }
    })
  }

  disconnect() {
    this.selecao.destroy()
  }
}
