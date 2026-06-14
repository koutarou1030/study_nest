class Users::SessionsController < Devise::SessionsController

  def guest_sign_in
    user = User.guest

    sign_in user

    redirect_to study_logs_path,
                notice: "ゲストログインしました"
  end

end
