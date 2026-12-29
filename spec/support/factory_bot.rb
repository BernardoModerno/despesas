RSpec.configure do |config|
  # Permite usar create e build sem o prefixo FactoryBot.
  config.include FactoryBot::Syntax::Methods
end
