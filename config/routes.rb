Rails.application.routes.draw do
  get 'game/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
  root "game#index"
  post "action", to: "game#action"
  post "reset", to: "game#reset"
end
