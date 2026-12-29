class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Toda página exige login, exceto as do próprio Devise.
  before_action :authenticate_usuario!, unless: :devise_controller?
end
