# config/routes.rb
Rails.application.routes.draw do
  root 'books#index'
  
  resources :books do
    resources :reviews, only: [:create]
  end
  
  resources :authors
  resources :genres
  resources :tags
  
  get 'search', to: 'search#index'
  get 'about', to: 'pages#about'
end