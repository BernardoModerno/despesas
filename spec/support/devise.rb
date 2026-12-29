RSpec.configure do |config|
  # sign_in e sign_out nos testes de requisição.
  config.include Devise::Test::IntegrationHelpers, type: :request
end
