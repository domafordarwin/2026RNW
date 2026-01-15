class ParentChild < ApplicationRecord
  belongs_to :parent, class_name: "User"
  belongs_to :child, class_name: "User"

  validates :parent_id, uniqueness: { scope: :child_id }
  validate :parent_must_be_parent_role
  validate :child_must_be_student_role

  private

  def parent_must_be_parent_role
    errors.add(:parent, "학부모 역할이어야 합니다") unless parent&.parent?
  end

  def child_must_be_student_role
    errors.add(:child, "학생 역할이어야 합니다") unless child&.student?
  end
end
