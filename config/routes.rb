Rails.application.routes.draw do
  root "tasks#index"
  resources :tasks, only: %i[create destroy] do
    patch :toggle, on: :member
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
