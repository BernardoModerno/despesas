require "rails_helper"

RSpec.describe CategoriaPolicy do
  let(:categoria) { create(:categoria) }
  let(:dono) { categoria.usuario }
  let(:outro) { create(:usuario) }

  [ :create?, :update?, :destroy? ].each do |acao|
    it "permite #{acao} somente ao dono" do
      expect(described_class.new(dono, categoria).public_send(acao)).to be(true)
      expect(described_class.new(outro, categoria).public_send(acao)).to be(false)
    end
  end

  it "traz no escopo somente as categorias do usuário" do
    create(:categoria, usuario: outro)
    escopo = described_class::Scope.new(dono, Categoria).resolve

    expect(escopo).to contain_exactly(categoria)
  end
end
