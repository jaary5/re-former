class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(
      username: params[:user][:username],
      email:    params[:user][:email],
      password: params[:user][:password]
    )

    if @user.save
      # Flash message with "notice"
      redirect_to "/users/new", notice: "Successfully Registered"
    else
      render :new, status: :unprocessable_entity
    end
  end
end
