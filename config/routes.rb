Rails.application.routes.draw do
  devise_for :users

  # 루트 페이지
  root "home#index"

  # 헬스 체크
  get "up" => "rails/health#show", as: :rails_health_check
end
