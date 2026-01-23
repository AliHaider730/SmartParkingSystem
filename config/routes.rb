Rails.application.routes.draw do
  resources :zones do
    resources :parking_areas do
      resources :parking_slots
    end
  end
  
  resources :vehicles
  
  resources :parking_requests
  
  # Analytics Route
  get 'analytics', to: 'analytics#index'

  # Root path (optional)
  root 'zones#index'
end