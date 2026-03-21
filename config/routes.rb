Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "audits#index"

  resources :audits do
    member do
      get :walk
      get :report
      patch :complete
    end
    resources :audit_vehicles, only: [:show, :create, :update] do
      collection do
        get :search
      end
    end
  end

  resources :audit_templates
  resource :settings, only: [:show, :update]
end
