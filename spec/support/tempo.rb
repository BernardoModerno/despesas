RSpec.configure do |config|
  # travel_to: fixa a data de hoje dentro de um teste.
  config.include ActiveSupport::Testing::TimeHelpers
end
