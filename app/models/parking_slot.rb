class ParkingSlot < ApplicationRecord
  belongs_to :parking_area
  validates :slot_number, presence: true, uniqueness: { scope: :parking_area_id }
  validates :available, inclusion: { in: [true, false] }
end
