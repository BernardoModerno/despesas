require "rails_helper"

RSpec.describe FiltroDeLancamentos do
  it "lê as datas no formato dd/mm/aaaa" do
    filtro = described_class.new(de: "01/03/2026", ate: "31/03/2026", tipo: "saida")

    expect(filtro).to be_valid
    expect(filtro).to have_attributes(de: Date.new(2026, 3, 1), ate: Date.new(2026, 3, 31), tipo: "saida")
  end

  it "sem nada preenchido, não está ativo" do
    filtro = described_class.new(tipo: "todos")

    expect(filtro).to be_valid
    expect(filtro).not_to be_ativo
  end

  it "avisa sobre data que não existe ou incompleta" do
    filtro = described_class.new(de: "31/02/2026", ate: "05/03")

    expect(filtro).not_to be_valid
    expect(filtro.errors).to include(:de, :ate)
    expect(filtro.texto_de).to eq("31/02/2026")
  end

  it "avisa quando a data final é anterior à inicial" do
    filtro = described_class.new(de: "10/03/2026", ate: "01/03/2026")

    expect(filtro).not_to be_valid
    expect(filtro.errors.full_messages).to contain_exactly("Data final é anterior à data inicial")
  end
end
