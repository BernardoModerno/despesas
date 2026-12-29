# O que a pessoa escolheu para filtrar a lista. Não vai para o banco.
class FiltroDeLancamentos
  include ActiveModel::Model

  attr_reader :mes, :de, :ate, :tipo
  # Como foi digitado, para voltar ao campo.
  attr_reader :texto_de, :texto_ate

  validate :datas_existem
  validate :periodo_em_ordem

  def initialize(mes: nil, de: nil, ate: nil, tipo: nil)
    # Opcional: sem mês, ou com um valor inválido, valem todos.
    @mes = Lancamento.ler_mes(mes)
    @texto_de = de.to_s.strip
    @texto_ate = ate.to_s.strip
    @de = ler_data(@texto_de)
    @ate = ler_data(@texto_ate)
    # Qualquer valor fora de entrada e saída significa "todos".
    @tipo = tipo.to_s if Categoria.tipos.key?(tipo.to_s)
  end

  def ativo?
    [ mes, @texto_de, @texto_ate, tipo ].any?(&:present?)
  end

  private

  def ler_data(texto)
    partes = texto.match(Lancamento::DATA_BRASILEIRA)
    return unless partes

    dia, mes, ano = partes.captures.map(&:to_i)
    Date.new(ano, mes, dia) if ano.positive? && Date.valid_date?(ano, mes, dia)
  end

  def datas_existem
    errors.add(:de, :invalid) if @texto_de.present? && de.nil?
    errors.add(:ate, :invalid) if @texto_ate.present? && ate.nil?
  end

  def periodo_em_ordem
    errors.add(:ate, :antes_do_inicio) if de && ate && ate < de
  end
end
