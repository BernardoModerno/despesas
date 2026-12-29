require "rails_helper"

RSpec.describe "Página inicial" do
  it "exige login" do
    get root_path

    expect(response).to redirect_to(new_usuario_session_path)
  end

  it "abre para quem está logado" do
    sign_in create(:usuario)
    get root_path

    expect(response).to have_http_status(:ok)
    assert_select "h1", "Despesas pessoais"
  end
end
