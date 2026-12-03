Rails.application.routes.draw do
  
  # Add www with redirect but only on production
  if Rails.env.production?
    constraints subdomain: false do
      get ":any", to: redirect(subdomain: "www", path: "/%{any}"), any: /.*/
      root to: redirect(subdomain: "www", path: "/"), as: :non_www_root
    end
  end
  
  # Subdomains: explorer.playground.amsterdam / dashboard.playground.amsterdam
  constraints subdomain: "explorer" do
    root to: "pages#explorer", as: :explorer_root
  end

  constraints subdomain: "dashboard" do
    root to: "pages#explorer", as: :dashboard_root
  end

  resource :session
  resources :passwords, param: :token
  resource :registration, only: %i[new create]
  
  resources :walls
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  
  # Old pages folded into the new structure keep working, within the visitor's locale
  localized_redirect = ->(path) { redirect { |params, _| [ params[:locale], path ].compact.join("/").prepend("/") } }

  scope "(:locale)", locale: /#{I18n.available_locales.join("|")}/ do
    get :maisonscript, to: "maison_script#index"

    # Main structure
    get "what-we-do", to: "pages#what_we_do", as: "what_we_do"
    get "how-we-work", to: "pages#how_we_work", as: "how_we_work"
    get :community, to: "pages#community", as: "community"
    get :projects, to: "pages#projects", as: "projects"
    get :about, to: "pages#about", as: "about"

    # Deeper pages
    get "who-we-are", to: "pages#who_we_are", as: "who_we_are"
    get "playing-the-future", to: "pages#playing_the_future", as: "playing_the_future"
    get :stories, to: "pages#stories", as: "stories"

    get "get-involved", to: localized_redirect.("community"), as: "get_involved"
    get "explore", to: localized_redirect.("projects"), as: "explore"
    get :now, to: localized_redirect.("projects"), as: "now"
    get "start-a-project", to: localized_redirect.("what-we-do"), as: "start_a_project"
    get :events, to: "pages#events", as: "events" 
    get "communities", to: "pages#communities", as: "communities"
    get :vision, to: "pages#vision", as: "vision"
    get :privacy, to: "pages#privacy", as: "privacy"
    get :calendar, to: "pages#calendar", as: "calendar"
    get :featured, to: "pages#featured", as: "featured"
    get :members, to: "pages#members", as: "members"
    get :governance, to: "pages#governance", as: "governance"
    get :token, to: "pages#token", as: "token"
    get :circles, to: "pages#circles", as: "circles"
    get :explorer, to: "pages#explorer", as: "explorer"
    get :cryptoartfriend, to: "pages#cryptoartfriend", as: "cryptoartfriend"
    get "crypto-art-friends", to: "pages#crypto_art_friends", as: "crypto_art_friends"
    get "become-crypto-art-friend", to: "pages#become_a_crypto_art_friend", as: "become_a_crypto_art_friend"
    get "current-exhibition", to: "pages#current_exhibition", as: "current_exhibition"
    root "pages#home"
  end
end
