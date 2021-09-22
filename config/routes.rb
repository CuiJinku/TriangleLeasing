Rails.application.routes.draw do
  resources :leasingagents
  resources :applicants
  resources :administers
  resources :properties
  resources :waitlists
  resources :applications
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
