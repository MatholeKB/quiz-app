class HomeController < ApplicationController
  before_action :require_login

  def index
    if current_user.admin?
      redirect_to admin_dashboard_path
    else
      redirect_to quizzes_path
    end
  end
end
