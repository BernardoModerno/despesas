# Entradas e saídas dos últimos meses, terminando no mês escolhido.
class EvolucaoMensalReport
  MESES = 6

  Mes = Data.define(:mes, :entradas, :saidas)

  def initialize(lancamentos, ultimo_mes)
    @lancamentos = lancamentos
    @ultimo_mes = ultimo_mes.beginning_of_month
  end

  # Do mais antigo ao mais novo. Mês sem lançamentos aparece zerado.
  def meses
    @meses ||= begin
      lista = (MESES - 1).downto(0).map { |atras| @ultimo_mes.prev_month(atras) }
      totais = TotaisMensaisQuery.new(@lancamentos, lista.first..@ultimo_mes.end_of_month).call

      lista.map do |mes|
        Mes.new(mes: mes,
          entradas: totais.fetch([ mes, "entrada" ], BigDecimal("0")),
          saidas: totais.fetch([ mes, "saida" ], BigDecimal("0")))
      end
    end
  end

  def vazio?
    meses.all? { |mes| mes.entradas.zero? && mes.saidas.zero? }
  end
end
