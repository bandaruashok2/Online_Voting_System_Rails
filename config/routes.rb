Rails.application.routes.draw do
  get "candidates/new"
  get "candidates/create"
  get "candidates/index"
  get "candidates/show"
  get "voters/new"
  get "voters/create"
  get "voters/login_form"
  get "voters/login"
  get "voters/authenticate"
  get "admins/dashboard"
  get "sessions/new"
  get "sessions/create"
  get "sessions/destroy"
  
  get "up" => "rails/health#show", as: :rails_health_check
  root 'home#index' # Home Page (This will be the first page displayed)
  # Admin signup routes
  get 'admins/sign_up', to: 'admins#new', as: 'admin_signup'
post 'admins/sign_up', to: 'admins#create'

  get 'admin/login', to: 'sessions#new'
  post 'admin/login', to: 'sessions#create'
  delete '/admins/logout', to: 'admins#logout', as: 'admin_logout'
  get 'admins/results', to: 'admins#results', as: 'results_page'

   # Admin dashboard
   get '/admins/dashboard', to: 'admins#dashboard', as: 'admin_dashboard'
   resources :sessions, only: [:new, :create, :destroy]

   namespace :admins do
    get 'dashboard', to: 'admins#dashboard'
    get 'results', to: 'admins#results'
    resources :elections, only: [:index, :show, :destroy]

  end

  # Voter routes
  resources :voters, only: [:new, :create]
  get 'voter/login', to: 'voters#login_form'
  post 'voter/login', to: 'voters#login'
  get 'vote', to: 'votes#new'
  post 'vote', to: 'votes#create'
  delete 'voter/logout', to: 'voters#logout', as: 'voter_logout'

  get "/voting_page", to: "votes#new", as: "voting_page"
  post "/cast_vote", to: "votes#create"
  get 'admin/votes', to: 'votes#index', as: 'admin_votes'
  # get 'results', to: 'votes#results', as: 'results_page'
  get 'vote_success', to: 'votes#success', as: 'vote_success'
  get "/voter_login", to: "sessions#new"
  post "/voter_login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  delete "/elections/destroy/:id", to:"elections#destroy", as: "election_destroy"

  # resources :elections do
  #   resources :candidates, only: [:new, :create, :destroy] do
  #     member do
  #       delete :remove_candidate  # ✅ Add this for removing candidates
  #     end
  #   end
  #   resources :parties, only: [:show]

  #   resources :votes, only: [:new, :create]
  #   resources :voters, only: [:new, :create]  # ✅ Move voters outside of candidates
  #   # ✅ Ensure the voting page route exists
  #   get 'voting_page', to: 'votes#new', as: 'election_voting_page'
  #   delete '/elections/:election_id/candidates/:id/remove_candidate', to: 'elections#remove_candidate', as: 'remove_candidate_election_candidate'

  # end

  resources :elections do
    resources :candidates, only: [:new, :create, :destroy] do
      member do
        delete :remove_candidate  # ✅ Correctly defined inside candidates
      end
    end
    resources :parties, only: [:show]
    resources :votes, only: [:new, :create]
    resources :voters, only: [:new, :create]
    get 'voting_page', to: 'votes#new', as: 'election_voting_page'
  end
  # resources :voters, only: [:index] 
  resources :voters, only: [:new, :create, :index, :destroy]
  get 'elections/:id/results', to: 'elections#results', as: 'election_results'
  get '/voting/:election_id', to: 'votes#new'
  get 'voter_created/:id', to: 'voters#voter_created', as: 'voter_created'

end
