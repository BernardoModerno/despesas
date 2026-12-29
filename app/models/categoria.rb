class Categoria < ApplicationRecord
  belongs_to :usuario

  enum :tipo, { entrada: "entrada", saida: "saida" }, validate: true

  normalizes :nome, with: ->(nome) { nome.squish }

  validates :nome, presence: true, length: { maximum: 50 },
    uniqueness: { scope: [ :usuario_id, :tipo ], case_sensitive: false }
end
