class RemoveTrainNameFromWagons < ActiveRecord::Migration[7.2]
  def change
    remove_column :wagons, :train_name, :string
  end
end
