class Exam < ApplicationRecord
  # Enums
  enum :status, { draft: 0, published: 1, archived: 2 }

  # Associations
  has_many :questions, dependent: :destroy
  has_many :submissions, dependent: :destroy

  # Validations
  validates :title, presence: true
  validates :target_grade, presence: true, inclusion: { in: 3..10 }
  validates :time_limit, presence: true, numericality: { greater_than: 0 }

  # Scopes
  scope :for_grade, ->(grade) { where(target_grade: grade) }
  scope :active, -> { published }
end
