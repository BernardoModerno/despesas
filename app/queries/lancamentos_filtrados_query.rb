# Aplica o filtro aos lançamentos já limitados ao usuário (policy_scope).
# Uma data inválida é ignorada; a tela avisa a pessoa.
class LancamentosFiltradosQuery
  def initialize(lancamentos, filtro)
    @lancamentos = lancamentos
    @filtro = filtro
  end

  def call
    resultado = @lancamentos
    resultado = resultado.where(data: @filtro.mes.all_month) if @filtro.mes
    resultado = resultado.where(data: @filtro.de..) if @filtro.de
    resultado = resultado.where(data: ..@filtro.ate) if @filtro.ate
    resultado = resultado.joins(:categoria).where(categorias: { tipo: @filtro.tipo }) if @filtro.tipo
    resultado
  end
end
