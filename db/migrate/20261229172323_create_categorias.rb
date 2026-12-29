class CreateCategorias < ActiveRecord::Migration[8.1]
  def change
    create_table :categorias do |t|
      t.string :nome, null: false, limit: 50
      t.string :tipo, null: false
      t.references :usuario, null: false, foreign_key: true

      t.timestamps
    end

    add_index :categorias, "usuario_id, tipo, lower(nome)", unique: true, name: "index_categorias_nome_unico"
    add_check_constraint :categorias, "tipo IN ('entrada', 'saida')", name: "categorias_tipo_valido"
  end
end
