class AddDefaultPriceToWagons < ActiveRecord::Migration[7.2]
  def change
    add_column :wagons, :default_price, :decimal, precision: 8, scale: 2
  end
end
