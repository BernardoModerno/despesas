require "rails_helper"

RSpec.describe "Dados de exemplo (db/seeds.rb)" do
  def semear
    load Rails.root.join("db/seeds.rb").to_s
  end

  before do
    allow($stdout).to receive(:puts)
    # O bin/ci deixa os dados de exemplo gravados no banco de testes.
    Usuario.where(email: "demo@exemplo.com").destroy_all
  end

  it "cria a conta de demonstração com lançamentos, sem datas no futuro" do
    semear
    demo = Usuario.find_by!(email: "demo@exemplo.com")

    expect(demo.categorias.count).to eq(7)
    expect(demo.lancamentos.count).to eq(45)
    expect(demo.lancamentos.maximum(:data)).to be <= Date.current
  end

  it "pode rodar de novo sem duplicar" do
    semear

    expect { semear }.not_to change { [ Usuario.count, Categoria.count, Lancamento.count ] }
  end

  it "não cria nada em produção" do
    allow(Rails.env).to receive(:production?).and_return(true)

    expect { semear }.not_to change(Usuario, :count)
  end
end
