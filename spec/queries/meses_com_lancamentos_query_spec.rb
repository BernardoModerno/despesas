require "rails_helper"

RSpec.describe MesesComLancamentosQuery do
  it "traz cada mês uma vez, somente dos lançamentos recebidos" do
    usuario = create(:usuario)
    [ "2026-03-02", "2026-03-30", "2025-07-15" ].each { |data| create(:lancamento, usuario: usuario, data: data) }
    create(:lancamento, data: "2024-01-01")

    meses = described_class.new(usuario.lancamentos).call

    expect(meses).to contain_exactly(Date.new(2026, 3, 1), Date.new(2025, 7, 1))
  end
end
