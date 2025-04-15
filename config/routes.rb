require "sidekiq/web"

Rails.application.routes.draw do
  get "cotacoes/index"
  resources :cotacaos
  devise_for :users

  authenticate :user do
    mount Sidekiq::Web => "/sidekiq"
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root to: "cotacoes#index"
end