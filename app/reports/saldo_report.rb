# Entradas menos saídas de um conjunto de lançamentos.
# Recebe os lançamentos já filtrados pelo usuário (e pela tela).
class SaldoReport
  def initialize(lancamentos)
    @lancamentos = lancamentos
  end

  def saldo
    totais = @lancamentos.joins(:categoria).group("categorias.tipo").sum(:valor)

    totais.fetch("entrada", BigDecimal("0")) - totais.fetch("saida", BigDecimal("0"))
  end
end
