class ParkingRequest < ApplicationRecord
  belongs_to :vehicle
  validates :requested_zone, presence: true
  
  # Status enumeration for the lifecycle of requests
  enum status: { requested: 0, allocated: 1, occupied: 2, released: 3, cancelled: 4 }

  before_create :set_initial_request_time

  private

  def set_initial_request_time
    self.requested_at = Time.current
  end
end
