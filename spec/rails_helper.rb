require "spec_helper"
ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
abort("Os testes não podem rodar em produção!") if Rails.env.production?
require "rspec/rails"

# Carrega as configurações e os auxiliares de spec/support.
Rails.root.glob("spec/support/**/*.rb").sort.each { |arquivo| require arquivo }

begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

RSpec.configure do |config|
  # Cada exemplo roda numa transação, desfeita no final.
  config.use_transactional_fixtures = true

  # O tipo (model, request) vem da pasta do arquivo.
  config.infer_spec_type_from_file_location!

  config.filter_rails_from_backtrace!
end
