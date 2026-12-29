require "rails_helper"

RSpec.describe TotaisPorCategoriaQuery do
  let(:usuario) { create(:usuario) }
  let(:mercado) { create(:categoria, usuario: usuario, nome: "Mercado") }
  let(:luz) { create(:categoria, usuario: usuario, nome: "Luz") }

  def lancar(categoria, valor, data)
    create(:lancamento, usuario: categoria.usuario, categoria: categoria, valor: valor, data: data)
  end

  def totais
    described_class.new(usuario.lancamentos, Date.new(2026, 3, 15)).call
  end

  it "soma por categoria, do maior para o menor" do
    lancar(luz, "90.00", "2026-03-10")
    lancar(mercado, "100.10", "2026-03-02")
    lancar(mercado, "0.20", "2026-03-20")

    expect(totais.map { |c| [ c.nome, c.tipo, c.total ] })
      .to eq([ [ "Mercado", "saida", BigDecimal("100.30") ], [ "Luz", "saida", BigDecimal("90") ] ])
  end

  it "inclui o primeiro e o último dia do mês, e nada de fora" do
    [ "2026-02-28", "2026-03-01", "2026-03-31", "2026-04-01" ].each { |data| lancar(mercado, "1.00", data) }

    expect(totais.sum(&:total)).to eq(2)
  end

  it "usa somente os lançamentos recebidos" do
    lancar(create(:categoria), "50.00", "2026-03-10")

    expect(totais).to be_empty
  end
end
