class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id

      if user.first_login?
        redirect_to first_password_change_path,
                    notice: "Please set a new password before continuing."
      elsif user.admin?
        redirect_to admin_dashboard_path, notice: "Welcome, admin!"
      else
        redirect_to root_path, notice: "Logged in successfully."
      end
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out."
  end
end
