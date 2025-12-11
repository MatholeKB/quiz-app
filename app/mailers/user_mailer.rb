class UserMailer < ApplicationMailer
  default from: "no-reply@matholekb.com"

  def invite(user, raw_password)
    @user        = user
    @raw_password = raw_password
    @login_url    = login_url

    mail to: @user.email, subject: "Your Matholekb Quiz account"
  end
end
