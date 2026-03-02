Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post '/register', to: 'users#create'
      post '/login',    to: 'sessions#create'
      delete '/logout', to: 'sessions#destroy'

      resources :events, only: [:index, :create, :show, :update, :destroy]
      resources :notes, only: [:index, :create, :destroy]
    end
  end
end