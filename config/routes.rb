# frozen_string_literal: true

Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", :as => :rails_health_check

  resources :posts, param: :handle, only: %i[index show]
  resources :now, only: :index
  resources :trips, only: :index

  namespace :admin do
    resources :posts, param: :handle
    resources :now, except: %i[show index]
    resources :sessions, only: %i[create new] do
      collection do
        post :logout, to: "sessions#destroy"
      end
    end
    root to: "admin/posts#index"
  end

  namespace :api do
    resources :trips, only: %i[create destroy]
  end

  mount Marksmith::Engine => Marksmith.configuration.mount_path

  root "posts#index"
  get :feed, to: "posts#index", defaults: {format: :xml}

  scope ".well-known" do
    resources :links, only: :index, to: "links#index", defaults: {format: :json}
  end

  # redirect all unrecognized paths to the root path.
  # match "*path" => "posts#index", via: %i[get post put patch delete], to: redirect("/")
end
