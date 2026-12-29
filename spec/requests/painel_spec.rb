require "rails_helper"

RSpec.describe "Painel" do
  let(:usuario) { create(:usuario) }

  def lancar(dono, valor, data)
    categoria = create(:categoria, usuario: dono)
    create(:lancamento, usuario: dono, categoria: categoria, valor: valor, data: data)
  end

  around { |exemplo| travel_to(Date.new(2026, 12, 29)) { exemplo.run } }

  it "exige login" do
    get root_path

    expect(response).to redirect_to(new_usuario_session_path)
  end

  context "com a pessoa logada" do
    before { sign_in usuario }

    it "mostra o mês atual, somando somente os próprios lançamentos" do
      lancar(usuario, "10.00", "2026-12-05")
      lancar(create(:usuario), "999.00", "2026-12-05")

      get root_path

      assert_select "h1", "Dezembro de 2026"
      assert_select "#total-saidas .h1", "R$ 10,00"
      assert_select "#total-saldo .h1", "-R$ 10,00"
    end

    it "filtra pelo mês do endereço" do
      lancar(usuario, "25.00", "2026-03-05")

      get root_path(mes: "2026-03")

      assert_select "h1", "Março de 2026"
      assert_select "#total-saidas .h1", "R$ 25,00"
    end

    it "mostra o mês atual quando o filtro é inválido" do
      [ "2026-13", "abc", "0000-01" ].each do |mes|
        get root_path(mes: mes)

        assert_select "h1", "Dezembro de 2026"
      end
    end
  end
end
