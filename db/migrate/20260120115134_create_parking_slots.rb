class CreateParkingSlots < ActiveRecord::Migration[8.0]
  def change
    create_table :parking_slots do |t|
      t.references :parking_area, null: false, foreign_key: true
      t.integer :slot_number
      t.boolean :available

      t.timestamps
    end
  end
end
