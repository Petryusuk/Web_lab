class Account::RoutesController < ApplicationController
  before_action :authenticate_user!

  def index
    @routes = collection
  end

  def show
    @route = resource
  end

  def new
    @route = Route.new
  end

  def edit
    @route = resource
  end

  def create
    @route = Route.new(route_params)

    if @route.save
      redirect_to account_route_path(@route), notice: "Route was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @route = resource

    if @route.update(route_params)
      redirect_to account_route_path(@route), notice: "Route was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @route = resource

    if @route.destroy
      redirect_to account_routes_path, status: :see_other, notice: "Route was successfully destroyed."
    else
      redirect_to account_routes_path, alert: "Failed to destroy route"
    end
  end

  private

  def collection
    Route.all
  end

  def resource
    collection.find(params[:id])
  end

  def route_params
    params.require(:route).permit(:title)
  end
end
