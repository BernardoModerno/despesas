# No Windows o Rails não consegue atualizar o banco de testes sozinho: ele
# chama "bin/rails" direto, sem passar pelo ruby, e a falha é silenciosa.
if Gem.win_platform?
  banco = ActiveRecord::Base.configurations.configs_for(env_name: "test").first

  unless ActiveRecord::Tasks::DatabaseTasks.schema_up_to_date?(banco)
    # O banco não pode ser apagado com conexões abertas.
    ActiveRecord::Base.connection_handler.clear_all_connections!(:all)
    system(RbConfig.ruby, "bin/rails", "db:test:prepare", chdir: Rails.root.to_s, exception: true)
  end
end
