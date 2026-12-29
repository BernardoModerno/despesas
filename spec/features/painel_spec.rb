require "rails_helper"

RSpec.describe "Painel do mês" do
  let(:usuario) { create(:usuario) }
  let(:salario) { create(:categoria, :entrada, usuario: usuario, nome: "Salário") }
  let(:mercado) { create(:categoria, usuario: usuario, nome: "Mercado") }
  let(:este_mes) { Date.current.beginning_of_month }
  let(:mes_passado) { este_mes.prev_month }

  before do
    create(:lancamento, usuario: usuario, categoria: salario, valor: "5000", data: este_mes)
    create(:lancamento, usuario: usuario, categoria: mercado, valor: "1200", data: este_mes)
    create(:lancamento, usuario: usuario, categoria: mercado, valor: "300", data: mes_passado)
    login_as usuario, scope: :usuario
    visit root_path
  end

  it "mostra os totais e as categorias" do
    expect(page).to have_css("#total-entradas", text: "R$ 5.000,00")
    expect(page).to have_css("#total-saidas", text: "R$ 1.200,00")
    expect(page).to have_css("#total-saldo .text-green", text: "R$ 3.800,00")
    expect(page).to have_css("#saidas-por-categoria td", text: "Mercado")
  end

  it "volta um mês pelo botão" do
    click_link "Mês anterior"

    expect(page).to have_css("#total-saidas", text: "R$ 300,00")
    expect(page).to have_css("#entradas-por-categoria", text: "Nada neste mês.")
  end

  it "troca de mês pela lista" do
    find(".ts-control").click
    find(".ts-dropdown .option[data-value='#{mes_passado.strftime('%Y-%m')}']").click

    expect(page).to have_css("#total-saidas", text: "R$ 300,00")
    expect(page).to have_current_path(/mes=#{mes_passado.strftime('%Y-%m')}/)
  end
end
