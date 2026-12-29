# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_29_182810) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "categorias", force: :cascade do |t|
    t.string "nome", limit: 50, null: false
    t.string "tipo", null: false
    t.bigint "usuario_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "usuario_id, tipo, lower((nome)::text)", name: "index_categorias_nome_unico", unique: true
    t.index ["usuario_id"], name: "index_categorias_on_usuario_id"
    t.check_constraint "tipo::text = ANY (ARRAY['entrada'::character varying, 'saida'::character varying]::text[])", name: "categorias_tipo_valido"
  end

  create_table "lancamentos", force: :cascade do |t|
    t.string "descricao", limit: 100, null: false
    t.decimal "valor", precision: 12, scale: 2, null: false
    t.date "data", null: false
    t.bigint "categoria_id", null: false
    t.bigint "usuario_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["categoria_id"], name: "index_lancamentos_on_categoria_id"
    t.index ["usuario_id", "data"], name: "index_lancamentos_on_usuario_id_and_data"
    t.index ["usuario_id"], name: "index_lancamentos_on_usuario_id"
    t.check_constraint "valor > 0::numeric", name: "lancamentos_valor_positivo"
  end

  create_table "usuarios", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_usuarios_on_email", unique: true
  end

  add_foreign_key "categorias", "usuarios"
  add_foreign_key "lancamentos", "categorias"
  add_foreign_key "lancamentos", "usuarios"
end
