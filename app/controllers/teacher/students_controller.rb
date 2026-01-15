# frozen_string_literal: true

class Teacher::StudentsController < Teacher::BaseController
  def index
    # 같은 학교의 학생들
    @students = User.where(role: :student, school_name: current_user.school_name)
                   .order(grade: :asc, class_number: :asc, name: :asc)
    
    # 각 학생의 응시 정보
    @student_submissions = {}
    @students.each do |student|
      @student_submissions[student.id] = student.submissions.completed.order(submitted_at: :desc)
    end
  end

  def show
    @student = User.find(params[:id])
    
    # 권한 체크: 같은 학교 학생만 조회 가능
    unless @student.school_name == current_user.school_name && @student.student?
      redirect_to teacher_students_path, alert: "해당 학생의 정보를 볼 수 없습니다."
      return
    end
    
    @submissions = @student.submissions.completed.includes(:exam).order(submitted_at: :desc)
  end

  def new
    @student = User.new
  end

  def create
    @student = User.new(student_params)
    @student.role = :student
    @student.school_name = current_user.school_name
    
    # student_code 자동 생성
    @student.student_code = generate_student_code
    
    # 임시 비밀번호 생성
    temp_password = "test4123"  # 추후 랜덤 생성으로 변경 가능
    @student.password = temp_password
    @student.password_confirmation = temp_password
    
    if @student.save
      redirect_to teacher_students_path, notice: "학생이 등록되었습니다. 임시 비밀번호: #{temp_password}"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def student_params
    params.require(:user).permit(:name, :email, :grade, :class_number)
  end

  def generate_student_code
    # STU + 타임스탬프 기반 코드
    "STU#{Time.current.to_i}"
  end
end
