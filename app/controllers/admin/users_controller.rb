# frozen_string_literal: true

class Admin::UsersController < Admin::BaseController
  def index
    @users = User.order(created_at: :desc)
    
    # 역할별 필터
    if params[:role].present?
      @users = @users.where(role: params[:role])
    end
    
    # 검색
    if params[:search].present?
      @users = @users.where("name LIKE ? OR email LIKE ?", 
                           "%#{params[:search]}%", 
                           "%#{params[:search]}%")
    end
    
    @users = @users.page(params[:page]).per(20) if defined?(Kaminari)
  end

  def show
    @user = User.find(params[:id])
    @submissions = @user.submissions.completed.includes(:exam).order(submitted_at: :desc)
  end

  def destroy
    @user = User.find(params[:id])
    
    # 자기 자신은 삭제 불가
    if @user == current_user
      redirect_to admin_users_path, alert: "자기 자신은 삭제할 수 없습니다."
      return
    end
    
    @user.destroy
    redirect_to admin_users_path, notice: "#{@user.name} 사용자가 삭제되었습니다."
  end
end
