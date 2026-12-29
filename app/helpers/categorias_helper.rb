module CategoriasHelper
  NOMES_DOS_TIPOS = { "entrada" => "Entrada", "saida" => "Saída" }.freeze

  def nome_do_tipo(tipo)
    NOMES_DOS_TIPOS.fetch(tipo)
  end
end
