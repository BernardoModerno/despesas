FactoryBot.define do
  factory :lancamento do
    usuario
    categoria { association(:categoria, usuario: usuario) }
    sequence(:descricao) { |n| "Lançamento #{n}" }
    valor { "10.00" }
    data { Date.current }
  end
end
