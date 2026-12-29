require "test_helper"

class InicioControllerTest < ActionDispatch::IntegrationTest
  test "mostra a página inicial em português" do
    sign_in usuarios(:um)
    get root_url

    assert_response :success
    assert_select "html[lang=?]", "pt-BR"
    assert_select "h1", /Despesas pessoais/
  end
end
