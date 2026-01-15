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

  alias_method :submitted?, :completed?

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

  def progress_percentage
    return 0 if exam.questions.count.zero?
    return 100 if completed?
    
    answered = answers&.keys&.count || 0
    (answered.to_f / exam.questions.count * 100).round
  end

  def grade_exam!
    return if answers.blank?

    total = 0
    analysis = Hash.new { |h, k| h[k] = { correct: 0, total: 0, score: 0, max_score: 0 } }

    exam.questions.each do |question|
      user_answer = answers[question.id.to_s]&.to_i
      category = question.category || "기타"
      
      analysis[category][:total] += 1
      analysis[category][:max_score] += question.score

      if user_answer == question.correct_answer
        total += question.score
        analysis[category][:correct] += 1
        analysis[category][:score] += question.score
      end
    end

    # 각 영역별 정답률 계산
    analysis.each do |category, data|
      data[:percentage] = data[:total].zero? ? 0 : (data[:correct].to_f / data[:total] * 100).round(1)
    end

    update!(total_score: total, result_analysis: analysis)
  end

  # 이전 메서드 호환성 유지
  alias_method :calculate_score!, :grade_exam!
end
