class ChangeUniqueIndexOnWagonsNumberAndTrain < ActiveRecord::Migration[7.2]
  def change
    add_index :wagons, [:number, :railway_train_id], unique: true, name: "index_wagons_on_number_and_train_id_unique"
  end
end
