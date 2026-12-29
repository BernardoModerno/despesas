require "rails_helper"

RSpec.describe "Autenticação" do
  let(:usuario) { create(:usuario) }

  it "usa rotas em português" do
    expect(new_usuario_session_path).to eq("/entrar")
    expect(destroy_usuario_session_path).to eq("/sair")
    expect(new_usuario_registration_path).to eq("/cadastro")
    expect(edit_usuario_registration_path).to eq("/cadastro/editar")
  end

  it "cadastra um usuário" do
    get "/cadastro"
    expect(response).to have_http_status(:ok)

    dados = attributes_for(:usuario)
    dados[:password_confirmation] = dados[:password]

    expect { post "/cadastro", params: { usuario: dados } }.to change(Usuario, :count).by(1)
    expect(response).to redirect_to(root_path)
  end

  it "entra e sai" do
    post "/entrar", params: { usuario: { email: usuario.email, password: usuario.password } }
    expect(response).to redirect_to(root_path)

    delete "/sair"
    get root_path
    expect(response).to redirect_to(new_usuario_session_path)
  end

  it "abre as telas da conta" do
    get "/entrar"
    assert_select "h1", "Entrar"

    sign_in usuario
    get "/cadastro/editar"
    assert_select "h1", "Minha conta"
  end
end
