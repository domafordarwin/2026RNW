# frozen_string_literal: true

class Parent::ChildrenController < Parent::BaseController
  def new
    # 자녀 연동 폼
  end

  def create
    student_code = params[:student_code]&.strip
    
    # student_code로 학생 찾기
    child = User.find_by(student_code: student_code, role: :student)
    
    unless child
      redirect_to new_parent_child_path, alert: "유효하지 않은 학생 코드입니다."
      return
    end
    
    # 이미 연동되어 있는지 확인
    if ParentChild.exists?(parent: current_user, child: child)
      redirect_to parent_dashboard_path, notice: "이미 연동된 자녀입니다."
      return
    end
    
    # 자녀 연동
    ParentChild.create!(parent: current_user, child: child)
    redirect_to parent_dashboard_path, notice: "#{child.name} 학생이 연동되었습니다."
  end

  def show
    @child = User.find(params[:id])
    
    # 권한 체크: 연동된 자녀만 조회 가능
    unless current_user.children.include?(@child)
      redirect_to parent_dashboard_path, alert: "해당 학생의 정보를 볼 수 없습니다."
      return
    end
    
    # 자녀의 모든 제출 기록
    @submissions = @child.submissions.completed.includes(:exam).order(submitted_at: :desc)
    
    # 통계
    @total_exams = @submissions.count
    @average_score = @submissions.average(:total_score)&.round(1) || 0
  end
end
