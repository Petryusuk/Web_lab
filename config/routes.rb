Rails.application.routes.draw do
  scope "/(:locale)", locale: /uk|en/ do
    resources :railway_trains
    devise_for :users, path: "account"

    namespace :account do
      get "profile" => "profile#show", :as => :profile
      resources :wagons
      resources :payments do
        post "cancel_seat" => "payments#cancel_seat", :as => :cancel_seat
        post "pay_for_seats" => "payments#pay_for_seats", :as => :pay_for_seats
      end
      resources :seats
      resources :routes
      resources :admin, only: [:index]
    end
    # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

    # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
    # Can be used by load balancers and uptime monitors to verify that the app is live.
    get "up" => "rails/health#show", :as => :rails_health_check

    # Render dynamic PWA files from app/views/pwa/*
    get "service-worker" => "rails/pwa#service_worker", :as => :pwa_service_worker
    get "manifest" => "rails/pwa#manifest", :as => :pwa_manifest

    # Defines the root path route ("/")
    root "home#index"
    get "home/about" => "home#about", :as => :about

    resources :payments

    resources :wagons, only: [:index, :show] do
      post "take_seats" => "payments#take_seats", :as => :take_seats
    end
  end
end
