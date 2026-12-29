module LancamentosHelper
  # Valor para o campo do formulário. Se o que foi digitado for inválido,
  # devolve o texto original para a pessoa corrigir.
  def valor_no_campo(lancamento)
    return lancamento.valor_before_type_cast if lancamento.valor.nil?

    number_with_precision(lancamento.valor, precision: 2, separator: ",", delimiter: ".")
  end

  def data_no_campo(lancamento)
    return l(lancamento.data) if lancamento.data

    # Data que não existe: volta para dd/mm/aaaa, como foi digitada.
    lancamento.data_before_type_cast.to_s.sub(/\A(\d{4})-(\d{2})-(\d{2})\z/, '\3/\2/\1')
  end

  def categorias_por_tipo(categorias, selecionada)
    grupos = categorias.group_by(&:tipo).map do |tipo, lista|
      [ nome_do_tipo(tipo), lista.map { |categoria| [ categoria.nome, categoria.id, { data: { tipo: categoria.tipo } } ] } ]
    end

    grouped_options_for_select(grupos, selecionada)
  end
end
