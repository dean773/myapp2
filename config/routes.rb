Rails.application.routes.draw do
  resources :adminries
  # Devise routes for Admin
  devise_for :admins

  # Admin dashboard
  namespace :admin do
    get "dashboard/index"
    resources :categories
    get 'dashboard', to: 'dashboard#index'
  end

  # Optional: redirect logged-in admins to dashboard, guests to home
  authenticated :admin do
    root to: 'admin/dashboard#index', as: :authenticated_admin_root
  end

  unauthenticated do
    root to: 'home#index', as: :unauthenticated_root
  end

  # Rails health check
  get "up" => "rails/health#show", as: :rails_health_check
end
