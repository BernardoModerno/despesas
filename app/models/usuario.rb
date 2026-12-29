class Usuario < ApplicationRecord
  # Sem :recoverable enquanto não houver envio de e-mail configurado.
  devise :database_authenticatable, :registerable, :rememberable, :validatable

  # A ordem importa: os lançamentos saem antes das categorias.
  has_many :lancamentos, dependent: :delete_all
  has_many :categorias, dependent: :destroy
end
