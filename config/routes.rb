Rails.application.routes.draw do
  resources :leasingagents
  resources :applicants
  resources :administers
  resources :properties
  resources :waitlists
  resources :applications
  resources :sessions, only: [:new, :create, :destroy]

  root 'home#index'

  get 'applicant_signup', to: "applicants#new", as: 'applicant_signup'
  get 'leasingagent_signup', to: "leasingagents#new", as: 'leasingagent_signup'


  get 'login', to: "sessions#new", as: 'login'
  get 'logout', to: "sessions#destroy", as: 'logout'
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
