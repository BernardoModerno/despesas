class Categoria < ApplicationRecord
  belongs_to :usuario
  has_many :lancamentos, dependent: :restrict_with_error

  enum :tipo, { entrada: "entrada", saida: "saida" }, validate: true

  normalizes :nome, with: ->(nome) { nome.squish }

  validates :nome, presence: true, length: { maximum: 50 },
    uniqueness: { scope: [ :usuario_id, :tipo ], case_sensitive: false }
  validate :tipo_nao_muda_com_lancamentos, on: :update

  private

  # Trocar o tipo transformaria entradas em saídas (e vice-versa).
  def tipo_nao_muda_com_lancamentos
    errors.add(:tipo, :em_uso) if tipo_changed? && lancamentos.exists?
  end
end
