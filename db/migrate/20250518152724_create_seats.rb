class CreateSeats < ActiveRecord::Migration[7.2]
  def change
    create_table :seats do |t|
      t.integer :number
      t.references :wagon, null: false, foreign_key: true
      t.decimal :price, precision: 8, scale: 2
      t.boolean :is_paid, null: false, default: false
      t.references :user, null: true, foreign_key: true

      t.timestamps
    end
  end
end
