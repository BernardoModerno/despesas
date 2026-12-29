class PainelController < ApplicationController
  def index
    lancamentos = policy_scope(Lancamento)
    mes = mes_escolhido

    @resumo = ResumoMensalReport.new(lancamentos, mes)
    @evolucao = EvolucaoMensalReport.new(lancamentos, mes)
  end

  private

  # Sem mês ou com um valor inválido, mostra o mês atual.
  def mes_escolhido
    Lancamento.ler_mes(params[:mes]) || Date.current
  end
end
