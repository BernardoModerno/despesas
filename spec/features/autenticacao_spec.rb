require "rails_helper"

RSpec.describe "Conta" do
  it "cadastra e sai" do
    visit new_usuario_registration_path
    fill_in "E-mail", with: "novo@exemplo.com"
    fill_in "Senha", with: "senha123"
    fill_in "Confirmação da senha", with: "senha123"
    click_button "Cadastrar"

    expect(page).to have_link("novo@exemplo.com")

    click_button "Sair"
    expect(page).to have_button("Entrar")
  end

  it "exclui a conta depois de confirmar" do
    usuario = create(:usuario)
    login_as usuario, scope: :usuario
    visit edit_usuario_registration_path

    accept_confirm { click_button "Excluir minha conta" }

    expect(page).to have_button("Entrar")
    expect(Usuario.exists?(usuario.id)).to be(false)
  end
end
