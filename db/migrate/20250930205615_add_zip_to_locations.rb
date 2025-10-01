class AddZipToLocations < ActiveRecord::Migration[8.0]
  def change
    add_column :locations, :zip, :string
  end
end
