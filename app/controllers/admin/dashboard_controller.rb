# frozen_string_literal: true

class Admin::DashboardController < Admin::BaseController
  def index
    # 전체 사용자 통계
    @total_users = User.count
    @students_count = User.where(role: :student).count
    @teachers_count = User.where(role: :teacher).count
    @parents_count = User.where(role: :parent).count
    
    # 시험 통계
    @total_exams = Exam.count
    @published_exams = Exam.published.count
    @draft_exams = Exam.draft.count
    
    # 제출 통계
    @total_submissions = Submission.count
    @completed_submissions = Submission.completed.count
    @average_score = Submission.completed.average(:total_score)&.round(1) || 0
    
    # 학교별 통계
    @schools = User.where(role: :student)
                  .group(:school_name)
                  .count
                  .sort_by { |k, v| -v }
                  .first(5)
    
    # 최근 가입 사용자
    @recent_users = User.order(created_at: :desc).limit(10)
    
    # 차트 데이터 (사용자 역할별)
    @user_role_data = {
      labels: ['학생', '교사', '학부모'],
      data: [@students_count, @teachers_count, @parents_count]
    }
  end
end
