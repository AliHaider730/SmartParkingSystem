class CreateParkingAreas < ActiveRecord::Migration[8.0]
  def change
    create_table :parking_areas do |t|
      t.references :zone, null: false, foreign_key: true
      t.string :name

      t.timestamps
    end
  end
end
