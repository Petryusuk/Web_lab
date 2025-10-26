class Account::SeatsController < ApplicationController
  before_action :authenticate_user!
  before_action :check_admin!

  def index
    @seats = collection
  end

  def show
    @seat = resource
  end

  def new
    @seat = Seat.new
  end

  def edit
    @seat = resource
  end

  def create
    @seat = Seat.new(seat_params)

    if @seat.save
      redirect_to account_seat_path(@seat), notice: "Seat was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @seat = resource

    if @seat.update(seat_params)
      redirect_to account_seat_path(@seat), notice: "Seat was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @seat = resource

    if @seat.destroy
      redirect_to account_seats_path, status: :see_other, notice: "Seat was successfully destroyed."
    else
      redirect_to account_seat_path(@seat), alert: "Failed to destroy seat"
    end
  end

  private

  def collection
    Seat.all
  end

  def resource
    collection.find(params[:id])
  end

  def check_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "You are not authorized to access this section."
    end
  end

  def seat_params
    params.require(:seat).permit(:number, :wagon_id, :price, :is_paid)
  end
end
