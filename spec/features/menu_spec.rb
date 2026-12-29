require "rails_helper"

RSpec.describe "Menu" do
  before { login_as create(:usuario), scope: :usuario }

  it "destaca a tela atual e mostra o título na aba" do
    visit lancamentos_path

    expect(page).to have_css(".nav-item.active", text: "Lançamentos")
    expect(page).to have_title("Lançamentos · Despesas")
  end

  context "no celular" do
    around do |exemplo|
      tamanho = page.current_window.size
      page.current_window.resize_to(390, 800)
      exemplo.run
    ensure
      page.current_window.resize_to(*tamanho)
    end

    it "fica recolhido e abre pelo botão" do
      visit root_path
      expect(page).to have_no_link("Categorias")

      click_button "Menu"
      click_link "Categorias"

      expect(page).to have_css("h1", text: "Categorias")
    end
  end
end
