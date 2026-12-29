require "rails_helper"

RSpec.describe TotaisMensaisQuery do
  let(:usuario) { create(:usuario) }
  let(:salario) { create(:categoria, :entrada, usuario: usuario) }
  let(:mercado) { create(:categoria, usuario: usuario) }

  def lancar(categoria, valor, data)
    create(:lancamento, usuario: categoria.usuario, categoria: categoria, valor: valor, data: data)
  end

  it "soma por mês e por tipo, somente no período e nos lançamentos recebidos" do
    lancar(salario, "100.00", "2026-03-01")
    lancar(mercado, "10.00", "2026-03-10")
    lancar(mercado, "5.50", "2026-03-31")
    lancar(mercado, "99.00", "2026-04-01")
    lancar(create(:categoria), "77.00", "2026-03-10")

    totais = described_class.new(usuario.lancamentos, Date.new(2026, 3, 1)..Date.new(2026, 3, 31)).call

    expect(totais).to eq([ Date.new(2026, 3, 1), "entrada" ] => 100, [ Date.new(2026, 3, 1), "saida" ] => BigDecimal("15.50"))
  end
end
