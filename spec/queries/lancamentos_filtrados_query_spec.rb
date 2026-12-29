require "rails_helper"

RSpec.describe LancamentosFiltradosQuery do
  let(:usuario) { create(:usuario) }
  let!(:antigo) { lancar("saida", "2026-02-28") }
  let!(:salario) { lancar("entrada", "2026-03-01") }
  let!(:mercado) { lancar("saida", "2026-03-31") }

  def lancar(tipo, data)
    categoria = create(:categoria, usuario: usuario, tipo: tipo)
    create(:lancamento, usuario: usuario, categoria: categoria, data: data)
  end

  def filtrar(**opcoes)
    described_class.new(usuario.lancamentos, FiltroDeLancamentos.new(**opcoes)).call
  end

  it "sem filtro, traz tudo" do
    expect(filtrar).to contain_exactly(antigo, salario, mercado)
  end

  it "filtra pelo período, incluindo os dias das pontas" do
    expect(filtrar(de: "01/03/2026", ate: "31/03/2026")).to contain_exactly(salario, mercado)
  end

  it "aceita só o início ou só o fim" do
    expect(filtrar(de: "02/03/2026")).to contain_exactly(mercado)
    expect(filtrar(ate: "28/02/2026")).to contain_exactly(antigo)
  end

  it "filtra pelo tipo" do
    expect(filtrar(tipo: "entrada")).to contain_exactly(salario)
    expect(filtrar(tipo: "saida")).to contain_exactly(antigo, mercado)
  end

  it "filtra pelo mês" do
    expect(filtrar(mes: "2026-03")).to contain_exactly(salario, mercado)
    expect(filtrar(mes: "todos")).to contain_exactly(antigo, salario, mercado)
  end

  it "junta período e tipo" do
    expect(filtrar(de: "01/03/2026", tipo: "saida")).to contain_exactly(mercado)
  end
end
