require "rails_helper"

RSpec.describe "Lançamentos" do
  let(:usuario) { create(:usuario) }
  let(:categoria) { create(:categoria, usuario: usuario, nome: "Mercado") }
  let!(:lancamento) { create(:lancamento, usuario: usuario, categoria: categoria, descricao: "Feira") }
  let!(:alheio) { create(:lancamento, descricao: "Aluguel") }
  let(:dados) { { descricao: "Padaria", valor: "1.234,56", data: "05/03/2026", categoria_id: categoria.id } }

  before { sign_in usuario }

  it "usa rotas em português" do
    expect(lancamentos_path).to eq("/lancamentos")
    expect(new_lancamento_path).to eq("/lancamentos/novo")
    expect(edit_lancamento_path(1)).to eq("/lancamentos/1/editar")
  end

  it "exige login" do
    sign_out :usuario
    get lancamentos_path

    expect(response).to redirect_to(new_usuario_session_path)
  end

  it "lista somente os próprios lançamentos" do
    get lancamentos_path

    assert_select "td span", "Feira"
    assert_select "td span", { text: "Aluguel", count: 0 }
  end

  it "oferece somente as próprias categorias" do
    get new_lancamento_path

    assert_select "option[value=?]", categoria.id.to_s
    assert_select "option[value=?]", alheio.categoria_id.to_s, count: 0
  end

  it "cria para o usuário logado, ignorando outro dono" do
    parametros = { lancamento: dados.merge(usuario_id: alheio.usuario_id) }

    expect { post lancamentos_path, params: parametros }.to change(usuario.lancamentos, :count).by(1)
    expect(usuario.lancamentos.last).to have_attributes(valor: BigDecimal("1234.56"), data: Date.new(2026, 3, 5))
  end

  it "recusa categoria de outro usuário" do
    parametros = { lancamento: dados.merge(categoria_id: alheio.categoria_id) }

    expect { post lancamentos_path, params: parametros }.not_to change(Lancamento, :count)
    expect(response).to have_http_status(:unprocessable_content)
  end

  it "mantém o que foi digitado quando há erro" do
    post lancamentos_path, params: { lancamento: dados.merge(data: "31/02/2026") }

    assert_select "input[name=?][value=?]", "lancamento[data]", "31/02/2026"
    assert_select "input[name=?][value=?]", "lancamento[valor]", "1.234,56"
  end

  it "atualiza" do
    patch lancamento_path(lancamento), params: { lancamento: dados }

    expect(response).to redirect_to(lancamentos_path)
    expect(lancamento.reload.descricao).to eq("Padaria")
  end

  it "exclui" do
    expect { delete lancamento_path(lancamento) }.to change(Lancamento, :count).by(-1)
  end

  it "não exclui categoria em uso e explica o motivo" do
    expect { delete categoria_path(categoria) }.not_to change(Categoria, :count)

    expect(flash[:alert]).to eq("Esta categoria tem lançamentos e não pode ser excluída.")
  end

  it "filtra sem mostrar os lançamentos de outra pessoa" do
    get lancamentos_path(tipo: "saida", de: "01/01/2000")

    assert_select "td span", "Feira"
    assert_select "td span", { text: "Aluguel", count: 0 }
  end

  it "oferece no filtro somente os meses dos próprios lançamentos" do
    lancamento.update!(data: "2026-03-10")
    alheio.update!(data: "2025-07-10")

    get lancamentos_path

    assert_select "#mes option[value=?]", "2026-03"
    assert_select "#mes option[value=?]", "2025-07", count: 0
  end

  it "mostra o saldo somente quando há filtro" do
    get lancamentos_path
    assert_select "#saldo-do-filtro", count: 0

    get lancamentos_path(tipo: "saida")
    assert_select "#saldo-do-filtro .text-primary", "-R$ 10,00"
  end

  it "avisa sobre filtro inválido" do
    get lancamentos_path(de: "31/02/2026")

    expect(response).to have_http_status(:ok)
    assert_select ".alert li", "Data inicial não é uma data válida"
  end

  describe "lançamento de outro usuário" do
    it "não abre para edição" do
      get edit_lancamento_path(alheio)

      expect(response).to have_http_status(:not_found)
    end

    it "não é alterado" do
      patch lancamento_path(alheio), params: { lancamento: dados }

      expect(response).to have_http_status(:not_found)
      expect(alheio.reload.descricao).to eq("Aluguel")
    end

    it "não é excluído" do
      expect { delete lancamento_path(alheio) }.not_to change(Lancamento, :count)
      expect(response).to have_http_status(:not_found)
    end
  end
end
