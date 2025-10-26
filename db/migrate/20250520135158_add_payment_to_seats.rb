class AddPaymentToSeats < ActiveRecord::Migration[7.2]
  def change
    add_reference :seats, :payment, foreign_key: true
  end
end
