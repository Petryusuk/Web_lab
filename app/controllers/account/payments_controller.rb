class Account::PaymentsController < ApplicationController
  before_action :authenticate_user!

  def show
    @payment = resource
  end

  def destroy
    @payment = resource

    if @payment.destroy
      redirect_to account_profile_path, notice: "Payment was successfully destroyed"
    else
      redirect_to account_profile_path, alert: "Failed to destroy payment"
    end
  end

  def pay_for_seats
    @payment = resource

    if @payment.update_with_seats
      redirect_to account_payment_path(@payment), notice: "You paid for the seats successfully"
    else
      redirect_to account_payment_path(@payment), status: :unprocessable_entity, alert: "Failed to pay for the seats"
    end
  end

  def cancel_seat
    @payment          = resource
    seat_to_cancel    = @payment.seats.find_by(id: cancel_params[:seat_id].to_i)
    @payment.amount  -= seat_to_cancel.price
    @payment.seat_ids = @payment.seat_ids.select { |id| id != cancel_params[:seat_id].to_i }

    if @payment.save
      redirect_to @payment, notice: "You canceled the seat successfully"
    else
      redirect_to account_profile_path, alert: "Failed to cancel the seat"
    end
  end

  private

  def resource
    Payment.find(params[:id] || params[:payment_id])
  end

  def cancel_params
    params.permit(:seat_id, :payment_id)
  end
end
