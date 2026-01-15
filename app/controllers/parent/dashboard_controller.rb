# frozen_string_literal: true

class Parent::DashboardController < Parent::BaseController
  def index
    # 연동된 자녀 목록
    @children = current_user.children.order(:grade, :name)
    
    # 자녀별 최근 제출 기록
    @children_submissions = {}
    @children.each do |child|
      @children_submissions[child.id] = child.submissions
                                             .completed
                                             .includes(:exam)
                                             .order(submitted_at: :desc)
                                             .limit(5)
    end
  end
end
