class PainelController < ApplicationController
  def index
    @resumo = ResumoMensalReport.new(policy_scope(Lancamento), mes_escolhido)
  end

  private

  # Sem mês ou com um valor inválido, mostra o mês atual.
  def mes_escolhido
    Lancamento.ler_mes(params[:mes]) || Date.current
  end
end
