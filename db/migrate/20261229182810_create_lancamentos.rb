class CreateLancamentos < ActiveRecord::Migration[8.1]
  def change
    create_table :lancamentos do |t|
      t.string :descricao, null: false, limit: 100
      t.decimal :valor, precision: 12, scale: 2, null: false
      t.date :data, null: false
      t.references :categoria, null: false, foreign_key: true
      t.references :usuario, null: false, foreign_key: true

      t.timestamps
    end

    add_index :lancamentos, [ :usuario_id, :data ]
    add_check_constraint :lancamentos, "valor > 0", name: "lancamentos_valor_positivo"
  end
end
