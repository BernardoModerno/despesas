class Lancamento < ApplicationRecord
  VALOR_MAXIMO = BigDecimal("9999999999.99")

  # "1.234,56" ou "1.234": o ponto separa milhares.
  VALOR_BRASILEIRO = /\A-?(\d+|\d{1,3}(\.\d{3})+),\d*\z|\A-?\d{1,3}(\.\d{3})+\z/
  DATA_BRASILEIRA = %r{\A(\d{2})/(\d{2})/(\d{4})\z}
  # aaaa-mm, como o mês vai no endereço.
  MES_NO_ENDERECO = /\A([12]\d{3})-(0[1-9]|1[0-2])\z/

  belongs_to :usuario
  belongs_to :categoria

  delegate :entrada?, :saida?, to: :categoria

  normalizes :descricao, with: ->(descricao) { descricao.squish }

  validates :descricao, presence: true, length: { maximum: 100 }
  validates :valor, numericality: { greater_than: 0, less_than_or_equal_to: VALOR_MAXIMO }
  validates :data, presence: true, unless: :data_invalida?
  validate :data_existe
  validate :categoria_do_mesmo_usuario

  # Primeiro dia do mês, ou nil se o texto não for um mês.
  def self.ler_mes(texto)
    partes = texto.to_s.match(MES_NO_ENDERECO)
    Date.new(partes[1].to_i, partes[2].to_i) if partes
  end

  def valor=(valor)
    valor = valor.strip.delete(".").tr(",", ".") if valor.is_a?(String) && valor.strip.match?(VALOR_BRASILEIRO)
    super
  end

  # Aceita dd/mm/aaaa, o formato digitado na tela.
  def data=(data)
    if data.is_a?(String) && (partes = data.strip.match(DATA_BRASILEIRA))
      data = "#{partes[3]}-#{partes[2]}-#{partes[1]}"
    end
    super
  end

  private

  def data_invalida?
    data.nil? && data_before_type_cast.present?
  end

  def data_existe
    errors.add(:data, :invalid) if data_invalida?
  end

  def categoria_do_mesmo_usuario
    return if categoria.nil? || categoria.usuario_id == usuario_id

    errors.add(:categoria, :de_outro_usuario)
  end
end
