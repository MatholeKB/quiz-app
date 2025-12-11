class PasswordsController < ApplicationController
  before_action :require_login

  def edit_first
    # just renders the form
  end

  def update_first
    if current_user.update(password_params.merge(first_login: false))
      redirect_to next_path_after_password_change,
                  notice: "Password updated successfully."
    else
      flash.now[:alert] = "Could not update password."
      render :edit_first, status: :unprocessable_entity
    end
  end

  private

  def password_params
    params.require(:user).permit(:password, :password_confirmation)
  end

  def next_path_after_password_change
    current_user.admin? ? admin_dashboard_path : root_path
  end
end
