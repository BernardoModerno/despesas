Rails.application.routes.draw do
  devise_for :usuarios, path: "",
    path_names: { sign_in: "entrar", sign_out: "sair", registration: "cadastro", sign_up: "", edit: "editar" }
  resources :categorias, except: :show, path_names: { new: "nova", edit: "editar" }
  resources :lancamentos, except: :show, path_names: { new: "novo", edit: "editar" }

  get "up" => "rails/health#show", as: :rails_health_check

  root "inicio#index"
end
