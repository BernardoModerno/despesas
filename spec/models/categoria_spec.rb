require "rails_helper"

RSpec.describe Categoria do
  let(:usuario) { create(:usuario) }

  it "tem uma factory válida" do
    expect(build(:categoria)).to be_valid
  end

  it "exige nome, tipo e dono" do
    categoria = described_class.new

    expect(categoria).not_to be_valid
    expect(categoria.errors).to include(:nome, :tipo, :usuario)
  end

  it "recusa tipo desconhecido" do
    categoria = build(:categoria, tipo: "outro")

    expect(categoria).not_to be_valid
    expect(categoria.errors).to include(:tipo)
  end

  it "remove espaços sobrando no nome" do
    expect(build(:categoria, nome: "  Conta   de luz ").nome).to eq("Conta de luz")
  end

  it "não repete nome no mesmo tipo, sem diferenciar maiúsculas" do
    create(:categoria, usuario: usuario, nome: "Mercado")
    repetida = build(:categoria, usuario: usuario, nome: "MERCADO")

    expect(repetida).not_to be_valid
    expect(repetida.errors).to include(:nome)
  end

  it "aceita o mesmo nome em outro tipo ou de outro usuário" do
    create(:categoria, usuario: usuario, nome: "Mercado")

    expect(build(:categoria, :entrada, usuario: usuario, nome: "Mercado")).to be_valid
    expect(build(:categoria, nome: "Mercado")).to be_valid
  end

  it "é excluída junto com o usuário" do
    create_list(:categoria, 2, usuario: usuario)

    expect { usuario.destroy! }.to change(described_class, :count).by(-2)
  end
end

RSpec.describe Categoria, "com lançamentos" do
  let(:categoria) { create(:lancamento).categoria }

  it "não pode ser excluída" do
    expect(categoria.destroy).to be(false)
    expect(categoria.errors.full_messages).to contain_exactly("Esta categoria tem lançamentos e não pode ser excluída.")
  end

  it "não pode mudar de tipo" do
    expect(categoria.update(tipo: "entrada")).to be(false)
    expect(categoria.errors).to include(:tipo)
  end

  it "pode mudar de nome" do
    expect(categoria.update(nome: "Outro nome")).to be(true)
  end
end
