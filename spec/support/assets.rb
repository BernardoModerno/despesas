# O "bundle exec rspec" não passa pelo Rake, então o JavaScript e o CSS são
# gerados aqui. Sem isso os testes rodariam com arquivos velhos ou ausentes.
RSpec.configure do |config|
  config.before(:suite) do
    system("pnpm run --silent build", chdir: Rails.root.to_s, exception: true)
  end
end
