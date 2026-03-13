Rails.application.routes.draw do
  devise_for :users
resources :expenses, only: %i[index new edit create update show destroy]
  get "up" => "rails/health#show", as: :rails_health_check
    root "expenses#index" 

end
