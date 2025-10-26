class AddUniqueIndexToSeats < ActiveRecord::Migration[7.2]
  def change
    add_index :seats, [:wagon_id, :number], unique: true
  end
end
