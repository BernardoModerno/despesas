class Usuario < ApplicationRecord
  # Sem :recoverable enquanto não houver envio de e-mail configurado.
  devise :database_authenticatable, :registerable, :rememberable, :validatable
end
