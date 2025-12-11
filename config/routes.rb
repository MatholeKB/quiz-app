Rails.application.routes.draw do
  # Sessions
  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  # First-time password change
  get   "password/first_change",  to: "passwords#edit_first",  as: :first_password_change
  patch "password/first_change",  to: "passwords#update_first"

  # -------------------------
  # ADMIN AREA
  # -------------------------
  namespace :admin do
    get "dashboard", to: "dashboard#index"

    resources :users do
      member do
        patch :reset_password
        post  :send_invite
      end
    end

    resources :quizzes do
      member do
        get  :run
        post :next_question
        post :reset_flow
      end

      resources :questions, except: [:show]
    end
  end

  # -------------------------
  # PLAYER QUIZ FLOW
  # -------------------------
  resources :quizzes, only: [:index, :show] do
    member do
      post :join
    end

    resource :play, only: [] do
      get  :question
      post :answer
      post :next     # for self-paced mode
      get  :finish
    end
  end

  root "home#index"
end
