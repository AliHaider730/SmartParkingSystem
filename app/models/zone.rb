class Zone < ApplicationRecord
  has_many :parking_areas, dependent: :destroy
  
  validates :name, presence: true
end
