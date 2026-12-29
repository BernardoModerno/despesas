require "rails_helper"

RSpec.describe Usuario do
  it "usa os plurais em português" do
    { "usuario" => "usuarios", "categoria" => "categorias", "lancamento" => "lancamentos" }.each do |singular, plural|
      expect(singular.pluralize).to eq(plural)
      expect(plural.singularize).to eq(singular)
    end
  end

  it "tem uma factory válida" do
    expect(build(:usuario)).to be_valid
  end

  it "exige e-mail e senha" do
    usuario = described_class.new

    expect(usuario).not_to be_valid
    expect(usuario.errors).to include(:email, :password)
  end
end
