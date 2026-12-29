module PainelHelper
  # Validadas juntas para daltonismo e contraste no fundo branco.
  COR_DAS_ENTRADAS = "#22a95b"
  COR_DAS_SAIDAS = "#b4232c"

  def dados_das_saidas(resumo)
    { rotulos: resumo.saidas.map(&:nome),
      series: [ serie("Saídas", resumo.saidas.map(&:total), COR_DAS_SAIDAS) ] }
  end

  def dados_da_evolucao(evolucao)
    { rotulos: evolucao.meses.map { |linha| l(linha.mes, format: "%b/%y") },
      series: [
        serie("Entradas", evolucao.meses.map(&:entradas), COR_DAS_ENTRADAS),
        serie("Saídas", evolucao.meses.map(&:saidas), COR_DAS_SAIDAS)
      ] }
  end

  # Uma faixa por categoria, para as barras não se apertarem.
  def altura_das_barras(totais)
    [ totais.size * 36 + 40, 260 ].max
  end

  def nome_do_mes(mes)
    l(mes, format: "%B de %Y").upcase_first
  end

  def endereco_do_mes(mes)
    root_path(mes: mes.strftime("%Y-%m"))
  end

  def cor_do_saldo(saldo)
    return "" if saldo.zero?

    saldo.positive? ? "text-green" : "text-red"
  end

  private

  # O número vira Float só para desenhar; as contas são feitas em decimal.
  def serie(nome, valores, cor)
    { nome: nome, valores: valores.map(&:to_f), cor: cor }
  end
end
