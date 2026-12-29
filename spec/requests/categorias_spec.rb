require "rails_helper"

RSpec.describe "Categorias" do
  let(:usuario) { create(:usuario) }
  let!(:categoria) { create(:categoria, usuario: usuario, nome: "Mercado") }
  let!(:alheia) { create(:categoria, nome: "Aluguel") }

  before { sign_in usuario }

  it "usa rotas em português" do
    expect(categorias_path).to eq("/categorias")
    expect(new_categoria_path).to eq("/categorias/nova")
    expect(edit_categoria_path(1)).to eq("/categorias/1/editar")
  end

  it "exige login" do
    sign_out :usuario
    get categorias_path

    expect(response).to redirect_to(new_usuario_session_path)
  end

  it "lista somente as próprias categorias" do
    get categorias_path

    expect(response).to have_http_status(:ok)
    assert_select "td", "Mercado"
    assert_select "td", { text: "Aluguel", count: 0 }
  end

  it "abre os formulários" do
    get new_categoria_path
    assert_select "h1", "Nova categoria"

    get edit_categoria_path(categoria)
    assert_select "input[value=?]", "Mercado"
  end

  it "cria para o usuário logado, ignorando outro dono" do
    dados = { nome: "Transporte", tipo: "saida", usuario_id: alheia.usuario_id }

    expect { post categorias_path, params: { categoria: dados } }.to change(usuario.categorias, :count).by(1)
    expect(response).to redirect_to(categorias_path)
  end

  it "mostra os erros ao criar" do
    expect { post categorias_path, params: { categoria: { nome: "", tipo: "saida" } } }.not_to change(Categoria, :count)

    expect(response).to have_http_status(:unprocessable_content)
    assert_select ".alert li", "Nome não pode ficar em branco"
  end

  it "atualiza" do
    patch categoria_path(categoria), params: { categoria: { nome: "Feira", tipo: "saida" } }

    expect(response).to redirect_to(categorias_path)
    expect(categoria.reload.nome).to eq("Feira")
  end

  it "exclui" do
    expect { delete categoria_path(categoria) }.to change(Categoria, :count).by(-1)
    expect(response).to redirect_to(categorias_path)
  end

  describe "categoria de outro usuário" do
    it "não abre para edição" do
      get edit_categoria_path(alheia)

      expect(response).to have_http_status(:not_found)
    end

    it "não é alterada" do
      patch categoria_path(alheia), params: { categoria: { nome: "Invadida" } }

      expect(response).to have_http_status(:not_found)
      expect(alheia.reload.nome).to eq("Aluguel")
    end

    it "não é excluída" do
      expect { delete categoria_path(alheia) }.not_to change(Categoria, :count)
      expect(response).to have_http_status(:not_found)
    end
  end
end
