module Admin
  class UsersController < ApplicationController
    before_action :require_admin
    before_action :set_user, only: [:edit, :update, :destroy, :reset_password, :send_invite]

    def index
      @users = User.order(:name)
    end

    def new
      @user = User.new(role: :player)
    end

    def create
      @user = User.new(user_params)

      temp_password = SecureRandom.alphanumeric(10)
      @user.password = temp_password
      @user.password_confirmation = temp_password
      @user.first_login = true

      if @user.save
        redirect_to admin_users_path,
          notice: "User created. Temporary password: #{temp_password}"
      else
        flash.now[:alert] = "Could not create user."
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @user.update(user_params)
        redirect_to admin_users_path, notice: "User updated."
      else
        flash.now[:alert] = "Could not update user."
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @user == current_user
        redirect_to admin_users_path, alert: "You cannot delete yourself."
      else
        @user.destroy
        redirect_to admin_users_path, notice: "User deleted."
      end
    end

    def reset_password
      temp_password = SecureRandom.alphanumeric(10)
      @user.password = temp_password
      @user.password_confirmation = temp_password
      @user.first_login = true

      if @user.save
        redirect_to admin_users_path,
          notice: "Password reset. New temporary password: #{temp_password}"
      else
        redirect_to admin_users_path,
          alert: "Could not reset password."
      end
    end

    def send_invite
      # Generate a random temporary password
      raw_password = SecureRandom.alphanumeric(12)

      @user.password              = raw_password
      @user.password_confirmation = raw_password
      @user.first_login           = true if @user.respond_to?(:first_login=)
      @user.invited_at            = Time.current if @user.respond_to?(:invited_at=)
      @user.save!

      # Send email (will go to log in development)
      UserMailer.invite(@user, raw_password).deliver_later

      redirect_to admin_users_path,
                  notice: "Invite sent to #{@user.email}."
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:name, :email, :role)
    end
  end
end
