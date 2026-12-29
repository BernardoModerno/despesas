require "rails_helper"

RSpec.describe "Gráficos do painel" do
  let(:usuario) { create(:usuario) }

  before { login_as usuario, scope: :usuario }

  # O que o Chart.js recebeu no gráfico de um cartão.
  def desenhado(cartao)
    expect(page).to have_css("##{cartao} canvas")

    page.evaluate_script(<<~JS)
      (() => {
        const canvas = document.querySelector("##{cartao} canvas")
        const { data } = window.Stimulus.getControllerForElementAndIdentifier(canvas, "grafico").grafico
        return { rotulos: data.labels, series: data.datasets.map((s) => [ s.label, s.data ]) }
      })()
    JS
  end

  it "desenha as saídas por categoria e os 6 meses" do
    mercado = create(:categoria, usuario: usuario, nome: "Mercado")
    create(:lancamento, usuario: usuario, categoria: mercado, valor: "120.50", data: Date.current)
    create(:lancamento, valor: "999", data: Date.current)

    visit root_path

    expect(desenhado("grafico-saidas")).to eq("rotulos" => [ "Mercado" ], "series" => [ [ "Saídas", [ 120.5 ] ] ])
    expect(desenhado("grafico-evolucao")["series"]).to eq([ [ "Entradas", [ 0, 0, 0, 0, 0, 0 ] ], [ "Saídas", [ 0, 0, 0, 0, 0, 120.5 ] ] ])

    find("summary", text: "Ver valores").click
    expect(page).to have_css("#grafico-evolucao td", text: "R$ 120,50")
  end

  it "avisa quando não há dados" do
    visit root_path

    expect(page).to have_css("#grafico-saidas", text: "Nada neste mês.")
    expect(page).to have_css("#grafico-evolucao", text: "Nada nestes meses.")
    expect(page).to have_no_css("canvas")
  end
end
