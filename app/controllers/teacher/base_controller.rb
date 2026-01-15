# frozen_string_literal: true

class Teacher::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :require_teacher!

  private

  def require_teacher!
    unless current_user.teacher? || current_user.admin?
      redirect_to root_path, alert: "교사 또는 관리자만 접근할 수 있습니다."
    end
  end
end
