require "rails_helper"

RSpec.describe SaldoReport do
  let(:usuario) { create(:usuario) }

  def lancar(tipo, valor)
    categoria = create(:categoria, usuario: usuario, tipo: tipo)
    create(:lancamento, usuario: usuario, categoria: categoria, valor: valor)
  end

  def saldo
    described_class.new(usuario.lancamentos).saldo
  end

  it "subtrai as saídas das entradas, somente dos lançamentos recebidos" do
    lancar("entrada", "100.00")
    lancar("saida", "130.50")
    create(:lancamento, valor: "999.00")

    expect(saldo).to eq(BigDecimal("-30.50"))
  end

  it "é zero sem lançamentos" do
    expect(saldo).to be_zero
  end
end
