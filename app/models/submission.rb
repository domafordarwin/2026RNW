class Submission < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :exam

  # Validations
  validates :user_id, uniqueness: { scope: :exam_id, message: "이미 응시한 시험입니다" }

  # Scopes
  scope :completed, -> { where.not(submitted_at: nil) }
  scope :in_progress, -> { where(submitted_at: nil) }
  scope :recent, -> { order(created_at: :desc) }

  # Methods
  def completed?
    submitted_at.present?
  end

  def in_progress?
    !completed?
  end

  def time_remaining
    return 0 if completed?
    return exam.time_limit * 60 if started_at.nil?

    elapsed = Time.current - started_at
    remaining = (exam.time_limit * 60) - elapsed.to_i
    [ remaining, 0 ].max
  end

  def calculate_score!
    return if answers.blank?

    total = 0
    analysis = {}

    exam.questions.each do |question|
      answer_key = "q_#{question.id}"
      user_answer = answers[answer_key].to_i

      if user_answer == question.correct_answer
        total += question.score
        analysis[question.category] ||= { correct: 0, total: 0, score: 0 }
        analysis[question.category][:correct] += 1
        analysis[question.category][:score] += question.score
      end

      analysis[question.category] ||= { correct: 0, total: 0, score: 0 }
      analysis[question.category][:total] += 1
    end

    update!(total_score: total, result_analysis: analysis)
  end
end
