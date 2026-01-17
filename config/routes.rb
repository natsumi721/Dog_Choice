Rails.application.routes.draw do

   root 'quizzes#top'

  # クイズ関連のルート
  get 'quizzes/top', to: 'quizzes#top', as: 'quiz_top'
  get 'quiz', to: 'quizzes#show', as: 'quiz'
  post 'quizzes/answer', to: 'quizzes#answer', as: 'check_answer'  # フォーム送信用
  get 'quizzes/answer', to: 'quizzes#answer', as: 'quiz_answer'    # 結果表示用
  get 'quizzes/final_result', to: 'quizzes#final_result', as: 'quizzes_final_result'

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
end
