class Account::ProfileController < ApplicationController
  before_action :authenticate_user!

  def show
    @user  = current_user
    @seats = seats_resource
  end

  def seats_resource
    current_user.seats
  end
end
