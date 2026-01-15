# frozen_string_literal: true

class Parent::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :require_parent!

  private

  def require_parent!
    unless current_user.parent? || current_user.admin?
      redirect_to root_path, alert: "학부모 또는 관리자만 접근할 수 있습니다."
    end
  end
end
