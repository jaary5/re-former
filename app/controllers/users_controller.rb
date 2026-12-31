class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      # Flash message with "notice"
      redirect_to new_user_path, notice: "Successfully Registered"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    set_user
  end

  def update
    set_user

    if @user.update(user_params)
      redirect_to edit_user_path(@user), notice: "User Successfully Updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:username, :email, :password)
  end
end
