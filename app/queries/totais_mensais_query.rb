# Soma, por mês e por tipo, os lançamentos de um período.
# Recebe os lançamentos já filtrados pelo usuário (policy_scope).
class TotaisMensaisQuery
  def initialize(lancamentos, periodo)
    @lancamentos = lancamentos
    @periodo = periodo
  end

  # { [ primeiro_dia_do_mes, "entrada" ] => total }
  def call
    @lancamentos.where(data: @periodo)
      .joins(:categoria)
      .group(Arel.sql("date_trunc('month', data)::date"), "categorias.tipo")
      .sum(:valor)
  end
end
