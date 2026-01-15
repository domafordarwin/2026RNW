# frozen_string_literal: true

class Teacher::DashboardController < Teacher::BaseController
  def index
    # 학교명 기준으로 학생 조회 (같은 학교의 학생들)
    @students = User.where(role: :student, school_name: current_user.school_name)
    
    # 모든 제출 기록 (같은 학교 학생들의)
    @submissions = Submission.completed
                              .joins(:user)
                              .where(users: { role: :student, school_name: current_user.school_name })
                              .includes(:user, :exam)
    
    # 통계 계산
    @total_students = @students.count
    @total_submissions = @submissions.count
    @completion_rate = @total_students.zero? ? 0 : (@submissions.select('DISTINCT user_id').count.to_f / @total_students * 100).round(1)
    
    # 평균 점수
    @average_score = @submissions.average(:total_score)&.round(1) || 0
    
    # 최고/최저 점수
    @highest_submission = @submissions.order(total_score: :desc).first
    @lowest_submission = @submissions.order(total_score: :asc).first
    
    # 영역별 평균 점수 데이터
    @category_data = calculate_category_averages
    
    # 최근 응시 내역 (최근 10개)
    @recent_submissions = @submissions.order(submitted_at: :desc).limit(10)
  end

  private

  def calculate_category_averages
    categories = {}
    
    @submissions.each do |submission|
      analysis = submission.result_analysis || {}
      
      analysis.each do |category, data|
        categories[category] ||= { total_score: 0, max_score: 0, count: 0 }
        categories[category][:total_score] += (data[:score] || data['score'] || 0)
        categories[category][:max_score] += (data[:max_score] || data['max_score'] || 0)
        categories[category][:count] += 1
      end
    end
    
    # 백분율로 변환
    result = {
      labels: [],
      scores: []
    }
    
    categories.each do |category, data|
      next if data[:count].zero? || data[:max_score].zero?
      
      average_percentage = (data[:total_score].to_f / data[:max_score] * 100).round(1)
      result[:labels] << category
      result[:scores] << average_percentage
    end
    
    result
  end
end
