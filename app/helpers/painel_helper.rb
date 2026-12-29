module PainelHelper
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
end
