class ChangeOriginAndDestinationToReferencesInRailwayTrains < ActiveRecord::Migration[7.2]
  def change
    remove_column :railway_trains, :origin, :string
    remove_column :railway_trains, :destination, :string

    add_reference :railway_trains, :origin, foreign_key: { to_table: :routes }
    add_reference :railway_trains, :destination, foreign_key: { to_table: :routes }
  end
end
