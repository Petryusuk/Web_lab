class RemoveUserFromSeats < ActiveRecord::Migration[7.2]
  def change
    remove_reference :seats, :user, null: false, foreign_key: true
  end
end
