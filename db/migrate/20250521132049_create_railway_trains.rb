class CreateRailwayTrains < ActiveRecord::Migration[7.2]
  def change
    create_table :railway_trains do |t|
      t.string :name
      t.string :origin
      t.string :destination
      t.datetime :departure_time
      t.datetime :arrival_time

      t.timestamps
    end
  end
end
