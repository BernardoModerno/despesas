require "rails_helper"

RSpec.describe EvolucaoMensalReport do
  let(:usuario) { create(:usuario) }
  let(:evolucao) { described_class.new(usuario.lancamentos, Date.new(2026, 3, 15)) }

  def lancar(data, valor)
    create(:lancamento, usuario: usuario, valor: valor, data: data)
  end

  it "traz 6 meses até o escolhido, atravessando o ano, com zero nos vazios" do
    lancar("2025-10-01", "1.00")
    lancar("2026-03-31", "3.00")
    lancar("2025-09-30", "9.00")

    expect(evolucao.meses.map(&:mes)).to eq((0..5).map { |n| Date.new(2025, 10, 1).next_month(n) })
    expect(evolucao.meses.map(&:saidas)).to eq([ 1, 0, 0, 0, 0, 3 ])
    expect(evolucao.meses.map(&:entradas)).to all(be_zero)
    expect(evolucao).not_to be_vazio
  end

  it "avisa quando não há nada no período" do
    expect(evolucao).to be_vazio
  end
end
