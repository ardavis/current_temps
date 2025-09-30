class AddLatLonToLocations < ActiveRecord::Migration[8.0]
  def change
    add_column :locations, :lat, :float
    add_column :locations, :lon, :float
  end
end
