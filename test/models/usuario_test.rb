require "test_helper"

class UsuarioTest < ActiveSupport::TestCase
  test "plurais em português" do
    { "usuario" => "usuarios", "categoria" => "categorias", "lancamento" => "lancamentos" }.each do |singular, plural|
      assert_equal plural, singular.pluralize
      assert_equal singular, plural.singularize
    end
  end

  test "exige e-mail e senha" do
    usuario = Usuario.new

    assert_not usuario.valid?
    assert usuario.errors[:email].any?
    assert usuario.errors[:password].any?
  end
end
