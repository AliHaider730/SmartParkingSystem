class CreateVehicles < ActiveRecord::Migration[8.0]
  def change
    create_table :vehicles do |t|
      t.string :vehicle_id
      t.integer :preferred_zone

      t.timestamps
    end
  end
end
