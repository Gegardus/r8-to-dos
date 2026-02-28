class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by_username(params[:username])
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to :tasks, notice: "You are successfully logged in."
    else
      redirect_to :new_session, alert: "Login failed."
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "You are successfully logged out."
  end
end
