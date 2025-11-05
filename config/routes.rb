Rails.application.routes.draw do
  get "up" => "rails/health#show", :as => :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  resources :user_imports, only: [:new, :create]
  get "/.well-known/appspecific/com.chrome.devtools.json" => redirect("/")

  root "user_imports#new"
end
