class RailwayTrainsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :check_admin!, except: [:index, :show]

  def index
    @query          = search_params
    @railway_trains = []

    @railway_trains = if @query.present?
      collection.where(origin: @query[:from], destination: @query[:to])
    else
      collection
    end
  end

  def show
    @railway_train = resource
    @wagons        = wagons_resource
  end

  def new
    @railway_train = RailwayTrain.new
  end

  def edit
    @railway_train = resource
  end

  def create
    @railway_train = RailwayTrain.new(railway_train_params)

    if @railway_train.save
      redirect_to @railway_train, notice: "Railway train was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @railway_train = resource

    if @railway_train.update(railway_train_params)
      redirect_to @railway_train, notice: "Railway train was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @railway_train = resource

    if @railway_train.destroy
      redirect_to railway_trains_path, status: :see_other, notice: "Railway train was successfully destroyed."
    else
      redirect_to railway_trains_path, alert: "Failed to destroy railway train"
    end
  end

  private

  def collection
    RailwayTrain.all
  end

  def resource
    collection.find(params[:id])
  end

  def wagons_resource
    resource.wagons
  end

  def check_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "You are not authorized to access this section."
    end
  end

  def search_params
    params.permit(:from, :to)
  end

  def railway_train_params
    params.require(:railway_train).permit(:name, :origin_id, :destination_id, :departure_time, :arrival_time)
  end
end
