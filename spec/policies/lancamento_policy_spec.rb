require "rails_helper"

RSpec.describe LancamentoPolicy do
  let(:lancamento) { create(:lancamento) }
  let(:dono) { lancamento.usuario }
  let(:outro) { create(:usuario) }

  [ :create?, :update?, :destroy? ].each do |acao|
    it "permite #{acao} somente ao dono" do
      expect(described_class.new(dono, lancamento).public_send(acao)).to be(true)
      expect(described_class.new(outro, lancamento).public_send(acao)).to be(false)
    end
  end

  it "traz no escopo somente os lançamentos do usuário" do
    create(:lancamento, usuario: outro)
    escopo = described_class::Scope.new(dono, Lancamento).resolve

    expect(escopo).to contain_exactly(lancamento)
  end
end
