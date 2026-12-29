require "capybara/rspec"
require "capybara/cuprite"

# Para ver o navegador durante o teste: defina HEADLESS=false.
Capybara.register_driver(:cuprite) do |app|
  Capybara::Cuprite::Driver.new(app,
    window_size: [ 1280, 800 ],
    headless: ENV["HEADLESS"] != "false",
    process_timeout: 30,
    timeout: 15,
    js_errors: true)
end

Capybara.server = :puma, { Silent: true }
# Os testes de spec/features usam sempre o Chrome.
Capybara.default_driver = :cuprite
Capybara.javascript_driver = :cuprite
# Encontra botões só com ícone pelo aria-label.
Capybara.enable_aria_label = true

RSpec.configure do |config|
  # Entrar direto, sem passar pela tela de login.
  config.include Warden::Test::Helpers, type: :feature
  config.after(:each, type: :feature) { Warden.test_reset! }

  # No Windows o processo não termina se o Chrome ficar aberto.
  config.after(:suite) do
    Capybara.send(:session_pool).each_value { |sessao| sessao.driver.quit if sessao.driver.respond_to?(:quit) }
  end
end
