class PaymentsController < ApplicationController
  before_action :authenticate_user!
  before_action :check_role!

  def index
    @payments = collection
  end

  def show
    @payment = resource
  end

  def edit
    @payment = resource
  end

  def update
    @payment = resource

    if @payment.update(payment_params)
      redirect_to @payment, notice: "Payment was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    @payment = resource

    if @payment.destroy
      redirect_to payments_path, status: :see_other, notice: "Payment was successfully destroyed."
    else
      redirect_to payments_path, alert: "Failed to destroy payment"
    end
  end

  def take_seats
    @wagon          = wagon_resource
    @seats          = seats_resource
    @payment        = Payment.new(payment_params)
    @payment.amount = @seats.sum(:price)

    if @payment.save
      redirect_to account_payment_path(@payment), notice: "Payment was successfully created"
    else
      redirect_to @wagon, alert: "Failed to create payment"
    end
  end

  private

  def collection
    Payment.ordered
  end

  def resource
    collection.find(params[:id])
  end

  def wagon_resource
    Wagon.find(params[:wagon_id])
  end

  def seats_resource
    Seat.where(id: params[:payment][:seat_ids])
  end

  def check_role!
    unless current_user.admin? || current_user.editor?
      redirect_to root_path, alert: "You do not have permission to access this page."
    end
  end

  def payment_params
    params.require(:payment).permit(:user_id, :status, seat_ids: [])
  end
end
