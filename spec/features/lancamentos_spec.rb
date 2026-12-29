require "rails_helper"

RSpec.describe "Lançamentos" do
  let(:usuario) { create(:usuario) }
  let!(:categoria) { create(:categoria, usuario: usuario, nome: "Mercado") }

  before { login_as usuario, scope: :usuario }

  it "cria um lançamento com as máscaras e a lista de categorias" do
    visit lancamentos_path
    click_link "Novo lançamento"

    fill_in "Descrição", with: "Compra do mês"
    fill_in "Valor", with: "1234,5"
    fill_in "Data", with: "05032026"
    find(".ts-control").click
    find(".ts-dropdown .option", text: "Mercado").click

    expect(page).to have_field("Valor", with: /\A1\.234,50?\z/)
    expect(page).to have_field("Data", with: "05/03/2026")

    click_button "Salvar"

    expect(page).to have_text("Lançamento criado.")
    expect(page).to have_css("td", text: "R$ 1.234,50")
    expect(page).to have_css("td", text: "05/03/2026")
  end

  it "mostra entradas em verde e saídas em vermelho na lista de categorias" do
    create(:categoria, :entrada, usuario: usuario, nome: "Salário")
    visit new_lancamento_path
    find(".ts-control").click

    expect(page).to have_css(".ts-dropdown .text-green", text: "Salário")
    expect(page).to have_css(".ts-dropdown .text-red", text: "Mercado")

    find(".ts-dropdown .option", text: "Mercado").click
    expect(page).to have_css(".ts-control .item.text-red", text: "Mercado")
  end

  it "edita sem perder o valor" do
    create(:lancamento, usuario: usuario, categoria: categoria, descricao: "Feira", valor: "2500.75")
    visit lancamentos_path

    click_link "Editar Feira"
    expect(page).to have_field("Valor", with: "2.500,75")
    click_button "Salvar"

    expect(page).to have_text("Lançamento atualizado.")
    expect(page).to have_css("td", text: "2.500,75")
  end

  it "filtra por período e por tipo, e limpa o filtro" do
    salario = create(:categoria, :entrada, usuario: usuario, nome: "Salário")
    create(:lancamento, usuario: usuario, categoria: salario, descricao: "Pagamento", data: "2026-03-05")
    create(:lancamento, usuario: usuario, categoria: categoria, descricao: "Feira", data: "2026-03-10")
    create(:lancamento, usuario: usuario, categoria: categoria, descricao: "Padaria", data: "2026-01-10")
    visit lancamentos_path

    fill_in "De", with: "01032026"
    fill_in "Até", with: "31032026"
    find("#tipo + .ts-wrapper .ts-control").click
    find("#tipo-ts-dropdown .option", text: "Saídas").click
    click_button "Filtrar"

    expect(page).to have_css("td", text: "Feira")
    expect(page).not_to have_css("td", text: "Pagamento")
    expect(page).not_to have_css("td", text: "Padaria")
    expect(page).to have_field("De", with: "01/03/2026")
    expect(page).to have_css("#saldo-do-filtro .text-primary", text: "-R$ 10,00")

    click_link "Limpar"
    expect(page).to have_css("td", text: "Padaria")
  end

  it "filtra por um mês escolhido na lista" do
    create(:lancamento, usuario: usuario, categoria: categoria, descricao: "Feira", data: "2026-03-10")
    create(:lancamento, usuario: usuario, categoria: categoria, descricao: "Padaria", data: "2026-01-10")
    visit lancamentos_path

    find("#mes + .ts-wrapper .ts-control").click
    find("#mes-ts-dropdown .option", text: "Março de 2026").click
    click_button "Filtrar"

    expect(page).to have_css("td", text: "Feira")
    expect(page).not_to have_css("td", text: "Padaria")
  end

  it "exclui depois de confirmar" do
    create(:lancamento, usuario: usuario, categoria: categoria, descricao: "Feira")
    visit lancamentos_path

    accept_confirm { click_button "Excluir Feira" }

    expect(page).to have_text("Lançamento excluído.")
    expect(page).not_to have_css("td", text: "Feira")
  end
end
