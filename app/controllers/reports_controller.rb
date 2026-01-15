# frozen_string_literal: true

class ReportsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_submission, only: [:show]

  # GET /reports
  def index
    # 현재 사용자의 모든 제출 기록 (제출 완료된 것만)
    @submissions = current_user.submissions
                               .completed
                               .includes(:exam)
                               .order(submitted_at: :desc)
  end

  # GET /reports/:id
  def show
    # 채점이 안 된 경우 채점 실행
    @submission.grade_exam! if @submission.total_score.nil?

    # 차트 데이터 준비
    @chart_data = prepare_chart_data
    
    # 통계 정보
    @total_questions = @submission.exam.questions.count
    @correct_count = calculate_correct_count
    @accuracy = (@correct_count.to_f / @total_questions * 100).round(1)
  end

  private

  def set_submission
    @submission = current_user.submissions.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to reports_path, alert: "결과를 찾을 수 없습니다."
  end

  def prepare_chart_data
    analysis = @submission.result_analysis || {}
    
    # 영역별 데이터 추출
    labels = []
    scores = []
    max_scores = []

    analysis.each do |category, data|
      labels << category
      scores << (data[:score] || data['score'] || 0)
      max_scores << (data[:max_score] || data['max_score'] || 0)
    end

    # 백분율로 변환
    percentages = scores.zip(max_scores).map do |score, max|
      max.zero? ? 0 : (score.to_f / max * 100).round(1)
    end

    {
      labels: labels,
      scores: percentages
    }
  end

  def calculate_correct_count
    return 0 if @submission.answers.blank?
    
    correct = 0
    @submission.exam.questions.each do |question|
      user_answer = @submission.answers[question.id.to_s]&.to_i
      correct += 1 if user_answer == question.correct_answer
    end
    correct
  end
end
