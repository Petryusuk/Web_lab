class Account::WagonsController < ApplicationController
  before_action :authenticate_user!
  before_action :check_admin!

  def index
    @wagons = collection
  end

  def show
    @wagon = resource
  end

  def new
    @wagon = Wagon.new
  end

  def edit
    @wagon = resource
  end

  def create
    @wagon = Wagon.new(wagon_params)

    if @wagon.save_with_seats
      redirect_to railway_train_path(@wagon.railway_train), notice: "Wagon was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @wagon = resource

    if @wagon.update(wagon_params)
      redirect_to @wagon, notice: "Wagon was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @wagon = resource

    if @wagon.destroy
      redirect_to wagons_path, status: :see_other, notice: "Wagon was successfully destroyed."
    else
      redirect_to wagons_path, alert: "Failed to destroy wagon"
    end
  end

  private

  def collection
    Wagon.all
  end

  def resource
    collection.find(params[:id])
  end

  def check_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "You are not authorized to access this section."
    end
  end

  def wagon_params
    params.require(:wagon).permit(:number, :seat_count, :default_price, :railway_train_id)
  end
end
