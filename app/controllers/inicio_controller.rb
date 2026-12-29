class InicioController < ApplicationController
  # O painel ainda não consulta dados. Remover na etapa 6.
  skip_after_action :verify_policy_scoped

  def index
  end
end
