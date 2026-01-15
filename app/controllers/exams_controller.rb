# frozen_string_literal: true

class ExamsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_exam, only: [:show, :take, :submit]

  # GET /exams
  def index
    @exams = Exam.where(status: :published)
                 .where(target_grade: current_user.grade)
                 .order(created_at: :desc)
  end

  # GET /exams/:id
  def show
    # 시험 상세 정보 및 시작 화면
    @submission = current_user.submissions.find_or_initialize_by(exam: @exam)
    
    # 이미 제출한 경우 결과 화면으로 리다이렉트
    # TODO: 결과 화면 구현 후 report_path(@submission)로 변경
    redirect_to exams_path, notice: "이미 제출한 시험입니다." if @submission.submitted?
  end

  # GET /exams/:id/take
  def take
    @submission = current_user.submissions.find_or_initialize_by(exam: @exam)
    
    # 이미 제출한 경우 결과 화면으로 리다이렉트
    if @submission.submitted?
      # TODO: 결과 화면 구현 후 report_path(@submission)로 변경
      redirect_to exams_path, alert: "이미 제출한 시험입니다."
      return
    end
    
    # 처음 시작하는 경우 started_at 기록
    if @submission.new_record? || @submission.started_at.nil?
      @submission.started_at = Time.current
      @submission.answers ||= {}
      @submission.save!
    end
    
    # 첫 번째 문제 또는 마지막으로 푼 문제
    @current_question = find_current_question
    @questions = @exam.questions.order(:id)
    @current_index = @questions.index(@current_question)
  end

  # POST /exams/:id/submit
  def submit
    @submission = current_user.submissions.find_by(exam: @exam)
    
    unless @submission
      redirect_to exams_path, alert: "응시 기록을 찾을 수 없습니다."
      return
    end
    
    if @submission.submitted?
      redirect_to report_path(@submission), alert: "이미 제출한 시험입니다."
      return
    end
    
    # 최종 제출 처리
    @submission.submitted_at = Time.current
    @submission.grade_exam!
    
    if @submission.save
      # TODO: 결과 화면 구현 후 report_path(@submission)로 변경
      redirect_to exams_path, notice: "시험이 제출되었습니다. 채점 결과를 확인하세요."
    else
      redirect_to take_exam_path(@exam), alert: "제출 중 오류가 발생했습니다."
    end
  end

  private

  def set_exam
    @exam = Exam.find(params[:id])
  end

  def find_current_question
    # 답변하지 않은 첫 번째 문제를 찾거나, 없으면 첫 번째 문제 반환
    @exam.questions.order(:id).find { |q| !@submission.answers&.key?(q.id.to_s) } || @exam.questions.order(:id).first
  end
end
