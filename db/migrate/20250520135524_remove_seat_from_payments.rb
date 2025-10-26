class RemoveSeatFromPayments < ActiveRecord::Migration[7.2]
  def change
    remove_reference :payments, :seat, null: false, foreign_key: true
  end
end
