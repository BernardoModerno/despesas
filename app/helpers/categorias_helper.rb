module CategoriasHelper
  def nome_do_tipo(tipo)
    Categoria.human_attribute_name("tipos.#{tipo}")
  end
end
