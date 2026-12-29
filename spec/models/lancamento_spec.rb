require "rails_helper"

RSpec.describe Lancamento do
  it "tem uma factory válida" do
    expect(build(:lancamento)).to be_valid
  end

  it "exige descrição, valor, data, categoria e dono" do
    lancamento = described_class.new

    expect(lancamento).not_to be_valid
    expect(lancamento.errors).to include(:descricao, :valor, :data, :categoria, :usuario)
  end

  it "recusa valor zero, negativo, grande demais ou que não é número" do
    [ "0", "-1", "10000000000", "abc" ].each do |valor|
      expect(build(:lancamento, valor: valor)).not_to be_valid, valor
    end
  end

  it "entende valores no formato brasileiro e com ponto decimal" do
    { "1.234,56" => "1234.56", "1.234" => "1234", "12,5" => "12.5", "12.50" => "12.5" }.each do |digitado, esperado|
      expect(build(:lancamento, valor: digitado).valor).to eq(BigDecimal(esperado)), digitado
    end
  end

  it "entende a data digitada como dd/mm/aaaa" do
    expect(build(:lancamento, data: "05/03/2026").data).to eq(Date.new(2026, 3, 5))
  end

  it "recusa data que não existe" do
    lancamento = build(:lancamento, data: "31/02/2026")

    expect(lancamento).not_to be_valid
    expect(lancamento.errors.full_messages).to contain_exactly("Data não é uma data válida")
  end

  it "recusa categoria de outro usuário" do
    lancamento = build(:lancamento, categoria: create(:categoria))

    expect(lancamento).not_to be_valid
    expect(lancamento.errors).to include(:categoria)
  end

  it "é entrada ou saída conforme a categoria" do
    expect(build(:lancamento)).to be_saida
  end

  it "é excluído junto com o usuário, assim como a categoria" do
    lancamento = create(:lancamento)

    expect { lancamento.usuario.destroy! }.to change(described_class, :count).by(-1).and change(Categoria, :count).by(-1)
  end
end
