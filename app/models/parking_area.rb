class ParkingArea < ApplicationRecord
  belongs_to :zone
  has_many :parking_slots, dependent: :destroy
  
  validates :name, presence: true
end
