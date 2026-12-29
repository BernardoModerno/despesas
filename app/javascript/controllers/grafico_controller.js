import { Controller } from "@hotwired/stimulus"
import Chart from "chart.js/auto"

const dinheiro = new Intl.NumberFormat("pt-BR", { style: "currency", currency: "BRL" })
// Nos eixos, sem centavos.
const dinheiroNoEixo = new Intl.NumberFormat("pt-BR", { style: "currency", currency: "BRL", maximumFractionDigits: 0 })

// Gráfico de barras com valores em reais.
// dados: { rotulos: [], series: [ { nome, valores: [], cor } ] }
export default class extends Controller {
  static values = { dados: Object, deitado: Boolean }

  connect() {
    const { rotulos, series } = this.dadosValue
    const eixoDosValores = this.deitadoValue ? "x" : "y"
    const eixoDosNomes = this.deitadoValue ? "y" : "x"

    this.grafico = new Chart(this.element, {
      type: "bar",
      data: {
        labels: rotulos,
        datasets: series.map((serie) => ({
          label: serie.nome,
          data: serie.valores,
          backgroundColor: serie.cor,
          borderRadius: 4,
          maxBarThickness: 24
        }))
      },
      options: {
        indexAxis: eixoDosNomes,
        maintainAspectRatio: false,
        interaction: { mode: "index", axis: eixoDosNomes, intersect: false },
        scales: {
          [eixoDosValores]: {
            beginAtZero: true,
            border: { display: false },
            ticks: { maxTicksLimit: 6, callback: (valor) => dinheiroNoEixo.format(valor) }
          },
          [eixoDosNomes]: { grid: { display: false } }
        },
        plugins: {
          // Com uma série só, o título do cartão já diz o que é.
          legend: { display: series.length > 1, position: "bottom" },
          tooltip: {
            callbacks: {
              label: (item) => `${item.dataset.label}: ${dinheiro.format(item.raw)}`
            }
          }
        }
      }
    })
  }

  disconnect() {
    this.grafico.destroy()
  }
}
