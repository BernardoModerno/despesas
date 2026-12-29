require "rails_helper"

RSpec.describe ResumoMensalReport do
  let(:usuario) { create(:usuario) }
  let(:resumo) { described_class.new(usuario.lancamentos, Date.new(2026, 3, 15)) }

  def lancar(tipo, valor, data = "2026-03-10")
    categoria = create(:categoria, usuario: usuario, tipo: tipo)
    create(:lancamento, usuario: usuario, categoria: categoria, valor: valor, data: data)
  end

  it "calcula entradas, saídas e saldo" do
    lancar("entrada", "1000.00")
    lancar("saida", "1200.50")

    expect(resumo).to have_attributes(total_entradas: 1000, total_saidas: BigDecimal("1200.50"), saldo: BigDecimal("-200.50"))
  end

  it "fica zerado em um mês sem lançamentos" do
    expect(resumo).to have_attributes(total_entradas: 0, total_saidas: 0, saldo: 0, entradas: [], saidas: [])
  end

  it "lista os meses com lançamentos, o atual e o escolhido, do mais novo ao mais antigo" do
    travel_to Date.new(2026, 12, 29) do
      lancar("saida", "1.00", "2025-07-09")
      lancar("saida", "1.00", "2025-07-20")

      expect(resumo.meses).to eq([ Date.new(2026, 12, 1), Date.new(2026, 3, 1), Date.new(2025, 7, 1) ])
    end
  end
end
