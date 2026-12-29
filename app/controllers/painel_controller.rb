class PainelController < ApplicationController
  # aaaa-mm, como vai no endereço: /?mes=2026-03
  MES = /\A([12]\d{3})-(0[1-9]|1[0-2])\z/

  def index
    @resumo = ResumoMensalReport.new(policy_scope(Lancamento), mes_escolhido)
  end

  private

  # Sem mês ou com um valor inválido, mostra o mês atual.
  def mes_escolhido
    partes = params[:mes].to_s.match(MES)

    partes ? Date.new(partes[1].to_i, partes[2].to_i) : Date.current
  end
end
