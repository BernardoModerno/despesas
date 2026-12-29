# Soma, por categoria, os lançamentos de um mês.
# Recebe os lançamentos já filtrados pelo usuário (policy_scope).
class TotaisPorCategoriaQuery
  Total = Data.define(:nome, :tipo, :total)

  def initialize(lancamentos, mes)
    @lancamentos = lancamentos
    @mes = mes
  end

  # Do maior para o menor total.
  def call
    somas = @lancamentos.where(data: @mes.all_month)
      .joins(:categoria)
      .group("categorias.id", "categorias.nome", "categorias.tipo")
      .sum(:valor)

    somas.map { |(_id, nome, tipo), total| Total.new(nome: nome, tipo: tipo, total: total) }
      .sort_by { |categoria| [ -categoria.total, categoria.nome ] }
  end
end
