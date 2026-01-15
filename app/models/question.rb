class Question < ApplicationRecord
  # Associations
  belongs_to :exam

  # Categories: 사실적 이해, 추론적 이해, 비판적 이해, 창의적 이해
  CATEGORIES = %w[factual inferential critical creative vocabulary].freeze

  # Validations
  validates :category, presence: true, inclusion: { in: CATEGORIES }
  validates :content_html, presence: true
  validates :options, presence: true
  validates :correct_answer, presence: true, numericality: { greater_than: 0 }
  validates :score, presence: true, numericality: { greater_than: 0 }
  validates :difficulty, presence: true, inclusion: { in: 1..5 }

  # Scopes
  scope :by_category, ->(category) { where(category: category) }
end
