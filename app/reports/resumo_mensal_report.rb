# Os números do painel em um mês.
class ResumoMensalReport
  attr_reader :mes

  def initialize(lancamentos, mes)
    @lancamentos = lancamentos
    @mes = mes.beginning_of_month
  end

  def entradas
    por_tipo.fetch("entrada", [])
  end

  def saidas
    por_tipo.fetch("saida", [])
  end

  def total_entradas
    entradas.sum(BigDecimal("0"), &:total)
  end

  def total_saidas
    saidas.sum(BigDecimal("0"), &:total)
  end

  def saldo
    total_entradas - total_saidas
  end

  # Meses para o filtro: os que têm lançamentos, o atual e o escolhido.
  def meses
    com_lancamentos = @lancamentos.distinct.pluck(Arel.sql("date_trunc('month', data)::date"))

    (com_lancamentos | [ Date.current.beginning_of_month, mes ]).sort.reverse
  end

  private

  def por_tipo
    @por_tipo ||= TotaisPorCategoriaQuery.new(@lancamentos, mes).call.group_by(&:tipo)
  end
end
