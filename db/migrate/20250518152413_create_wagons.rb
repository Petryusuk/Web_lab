class CreateWagons < ActiveRecord::Migration[7.2]
  def change
    create_table :wagons do |t|
      t.integer :number
      t.string :train_name
      t.integer :seat_count

      t.timestamps
    end
  end
end
