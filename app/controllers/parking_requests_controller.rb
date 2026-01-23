class ParkingRequestsController < ApplicationController
  def create
    @parking_request = ParkingRequest.new(parking_request_params)
    if @parking_request.save
      allocate_parking_slot(@parking_request)
      redirect_to parking_request_path(@parking_request), notice: 'Request submitted successfully.'
    else
      render :new
    end
  end

  private

  def parking_request_params
    params.require(:parking_request).permit(:vehicle_id, :requested_zone)
  end

  def allocate_parking_slot(request)
    zone = Zone.find(request.requested_zone)
    available_slot = zone.parking_areas.includes(:parking_slots).where(parking_slots: { available: true }).first&.parking_slots&.first
    if available_slot
      available_slot.update(available: false)
      request.update(status: 'allocated')
    else
      request.update(status: 'cancelled')
    end
  end
end