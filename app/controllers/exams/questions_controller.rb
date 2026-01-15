# frozen_string_literal: true

class Exams::QuestionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_exam
  before_action :set_submission
  before_action :set_question

  # GET /exams/:exam_id/questions/:id
  def show
    @questions = @exam.questions.order(:id)
    @current_index = @questions.index(@question)
    @total_questions = @questions.count
    
    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end

  # PATCH /exams/:exam_id/questions/:id/save_answer
  def save_answer
    answer = params[:answer].to_i
    
    # answers가 nil인 경우 빈 해시로 초기화
    @submission.answers ||= {}
    @submission.answers[@question.id.to_s] = answer
    
    if @submission.save
      render json: { 
        success: true, 
        message: "답안이 저장되었습니다.",
        answered_count: @submission.answers.keys.count,
        total_count: @exam.questions.count
      }
    else
      render json: { 
        success: false, 
        message: "저장 중 오류가 발생했습니다." 
      }, status: :unprocessable_entity
    end
  end

  private

  def set_exam
    @exam = Exam.find(params[:exam_id])
  end

  def set_submission
    @submission = current_user.submissions.find_by(exam: @exam)
    
    unless @submission
      redirect_to exam_path(@exam), alert: "먼저 시험을 시작해주세요."
    end
  end

  def set_question
    @question = @exam.questions.find(params[:id])
  end
end
