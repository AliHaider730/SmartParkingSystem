class CreateParkingRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :parking_requests do |t|
      t.references :vehicle, null: false, foreign_key: true
      t.integer :requested_zone
      t.string :status

      t.timestamps
    end
  end
end
