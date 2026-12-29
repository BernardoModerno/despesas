class ApplicationController < ActionController::Base
  include Pundit::Authorization

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Toda página exige login, exceto as do próprio Devise.
  before_action :authenticate_usuario!, unless: :devise_controller?

  rescue_from Pundit::NotAuthorizedError, with: :acesso_negado

  private

  # O Pundit procura current_user por padrão.
  def pundit_user
    current_usuario
  end

  def acesso_negado
    redirect_to root_path, alert: "Você não tem permissão para fazer isso."
  end
end
