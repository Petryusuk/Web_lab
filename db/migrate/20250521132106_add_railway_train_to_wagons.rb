class AddRailwayTrainToWagons < ActiveRecord::Migration[7.2]
  def change
    add_reference :wagons, :railway_train, foreign_key: true
  end
end
