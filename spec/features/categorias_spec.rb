require "rails_helper"

RSpec.describe "Categorias" do
  let(:usuario) { create(:usuario) }

  it "entra pela tela de login e cria uma categoria" do
    visit new_usuario_session_path
    fill_in "E-mail", with: usuario.email
    fill_in "Senha", with: usuario.password
    click_button "Entrar"

    click_link "Categorias"
    click_link "Nova categoria"
    fill_in "Nome", with: "Transporte"
    choose "Saída"
    click_button "Salvar"

    expect(page).to have_text("Categoria criada.")
    expect(page).to have_css("td", text: "Transporte")
  end

  it "edita uma categoria" do
    create(:categoria, usuario: usuario, nome: "Mercado")
    login_as usuario, scope: :usuario
    visit categorias_path

    click_link "Editar Mercado"
    fill_in "Nome", with: "Feira"
    click_button "Salvar"

    expect(page).to have_text("Categoria atualizada.")
    expect(page).to have_css("td", text: "Feira")
  end

  it "pede confirmação antes de excluir" do
    create(:categoria, usuario: usuario, nome: "Mercado")
    login_as usuario, scope: :usuario
    visit categorias_path

    dismiss_confirm { click_button "Excluir Mercado" }
    expect(page).to have_css("td", text: "Mercado")

    accept_confirm { click_button "Excluir Mercado" }
    expect(page).to have_text("Categoria excluída.")
    expect(page).not_to have_css("td", text: "Mercado")
  end
end
