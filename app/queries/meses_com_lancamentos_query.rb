# Os meses (dia 1) em que há lançamentos, para as listas de filtro.
# Recebe os lançamentos já limitados ao usuário (policy_scope).
class MesesComLancamentosQuery
  def initialize(lancamentos)
    @lancamentos = lancamentos
  end

  def call
    @lancamentos.distinct.pluck(Arel.sql("date_trunc('month', data)::date"))
  end
end
