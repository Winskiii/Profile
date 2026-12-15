Rails.application.routes.draw do
  root "pages#home"

  resources :projects, only: :show, param: :slug
  resources :educations, only: :show, param: :slug
  resources :organizations, only: :show, param: :slug
  resources :messages, only: :create

  get "/resume", to: "resumes#show", as: :resume
  get "/sitemap.xml", to: "sitemaps#show", defaults: { format: :xml }, as: :sitemap

  match "/404", to: "errors#not_found", via: :all
  match "/500", to: "errors#internal_error", via: :all

  # Reveal health status on /up that returns 200 if the app boots with no exceptions.
  get "up" => "rails/health#show", as: :rails_health_check
end
