require "test_helper"

class AutenticacaoTest < ActionDispatch::IntegrationTest
  test "rotas em português" do
    assert_equal "/entrar", new_usuario_session_path
    assert_equal "/sair", destroy_usuario_session_path
    assert_equal "/cadastro", new_usuario_registration_path
    assert_equal "/cadastro/editar", edit_usuario_registration_path
  end

  test "cadastra um usuário" do
    get "/cadastro"
    assert_response :success

    assert_difference "Usuario.count" do
      post "/cadastro", params: { usuario: { email: "novo@exemplo.com", password: "senha123", password_confirmation: "senha123" } }
    end
    assert_redirected_to root_path
  end

  test "entra e sai" do
    post "/entrar", params: { usuario: { email: "um@exemplo.com", password: "senha123" } }
    assert_redirected_to root_path

    delete "/sair"
    get root_path
    assert_redirected_to new_usuario_session_path
  end

  test "telas da conta abrem" do
    get "/entrar"
    assert_select "h1", "Entrar"

    sign_in usuarios(:um)
    get "/cadastro/editar"
    assert_select "h1", "Minha conta"
  end
end
