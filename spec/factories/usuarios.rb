FactoryBot.define do
  factory :usuario do
    sequence(:email) { |n| "usuario#{n}@exemplo.com" }
    password { "senha123" }
  end
end
