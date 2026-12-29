FactoryBot.define do
  factory :categoria do
    usuario
    sequence(:nome) { |n| "Categoria #{n}" }
    tipo { "saida" }

    trait :entrada do
      tipo { "entrada" }
    end
  end
end
