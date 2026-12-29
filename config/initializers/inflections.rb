# Plurais em português. O Rails usa as regras do inglês para nomes de
# modelos e tabelas, por isso as exceções são declaradas em :en.
ActiveSupport::Inflector.inflections(:en) do |inflect|
  inflect.irregular "usuario", "usuarios"
  inflect.irregular "categoria", "categorias"
  inflect.irregular "lancamento", "lancamentos"
end
