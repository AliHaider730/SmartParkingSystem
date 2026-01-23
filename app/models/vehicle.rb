class Vehicle < ApplicationRecord
  validates :vehicle_id, presence: true
  validates :preferred_zone, presence: true
end
