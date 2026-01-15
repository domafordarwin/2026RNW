class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Enums
  enum :role, { student: 0, teacher: 1, parent: 2, admin: 3 }

  # Associations
  has_many :submissions, dependent: :destroy

  # 학부모-자녀 관계
  has_many :parent_children_as_parent, class_name: "ParentChild", foreign_key: :parent_id, dependent: :destroy
  has_many :children, through: :parent_children_as_parent, source: :child

  has_many :parent_children_as_child, class_name: "ParentChild", foreign_key: :child_id, dependent: :destroy
  has_many :parents, through: :parent_children_as_child, source: :parent

  # Validations
  validates :name, presence: true
  validates :role, presence: true
  validates :student_code, uniqueness: true, allow_blank: true

  # Callbacks
  before_create :generate_student_code, if: :student?

  # Role check methods
  def student?
    role == "student"
  end

  def teacher?
    role == "teacher"
  end

  def parent?
    role == "parent"
  end

  def admin?
    role == "admin"
  end

  private

  def generate_student_code
    self.student_code = SecureRandom.alphanumeric(8).upcase
  end
end
