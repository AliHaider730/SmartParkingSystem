class AnalyticsController < ApplicationController
  def index
    @average_parking_duration = average_parking_duration
    @zone_utilization_rates = Zone.all.map { |zone| [zone, zone_utilization_rate(zone)] }.to_h
    @total_requests = ParkingRequest.count
    @cancelled_requests = ParkingRequest.where(status: 'cancelled').count
  end

  private

  def average_parking_duration
    # Calculate average only if there are completed requests
    ParkingRequest.where(status: 'released').pluck(:requested_at, :released_at).map do |requested_at, released_at|
      (released_at - requested_at) / 3600.0 if requested_at && released_at
    end.compact.average || 0 # Convert to hours
  end

  def zone_utilization_rate(zone)
    total_slots = zone.parking_areas.includes(parking_slots: :parking_slots).flat_map(&:parking_slots).count
    occupied_slots = zone.parking_areas.includes(parking_slots: :parking_slots).flat_map(&:parking_slots).select { |slot| !slot.available }.count
    total_slots.positive? ? (occupied_slots.to_f / total_slots * 100) : 0
  end
end