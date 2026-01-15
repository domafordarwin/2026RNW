Rails.application.routes.draw do
  devise_for :users

  # 루트 페이지
  root "home#index"

  # 시험 (Exams)
  resources :exams, only: [:index, :show] do
    member do
      get :take      # 시험 응시 화면
      post :submit   # 최종 제출
    end
    
    # 중첩된 문제 리소스
    resources :questions, only: [:show], controller: 'exams/questions' do
      member do
        patch :save_answer  # 답안 자동 저장
      end
    end
  end

  # 시험 결과 (Reports)
  resources :reports, only: [:index, :show]

  # 교사 포털 (Teacher)
  namespace :teacher do
    get 'dashboard', to: 'dashboard#index', as: 'dashboard'
    resources :students, only: [:index, :new, :create, :show]
  end

  # 학부모 포털 (Parent)
  namespace :parent do
    get 'dashboard', to: 'dashboard#index', as: 'dashboard'
    resources :children, only: [:new, :create, :show]
  end

  # 관리자 포털 (Admin)
  namespace :admin do
    get 'dashboard', to: 'dashboard#index', as: 'dashboard'
    resources :users, only: [:index, :show, :destroy]
    resources :exams
  end

  # 헬스 체크
  get "up" => "rails/health#show", as: :rails_health_check
end
