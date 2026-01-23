class ParkingSlotsController < ApplicationController
  before_action :set_parking_area, only: [:index, :new, :create, :show, :edit, :update, :destroy]
  before_action :set_parking_slot, only: [:show, :edit, :update, :destroy]

  # GET /zones/:zone_id/parking_areas/:parking_area_id/parking_slots
  def index
    @parking_area = ParkingArea.find(params[:parking_area_id])
    @zone = @parking_area.zone # Ensure @zone is loaded here
    @parking_slots = @parking_area.parking_slots
  end

  # GET /zones/:zone_id/parking_areas/:parking_area_id/parking_slots/new
  def new
    @parking_slot = @parking_area.parking_slots.build  # Initialize a new parking slot
  end

  # POST /zones/:zone_id/parking_areas/:parking_area_id/parking_slots
  def create
    @parking_slot = @parking_area.parking_slots.build(parking_slot_params)
    if @parking_slot.save
      redirect_to zone_parking_area_parking_slots_path(@parking_area.zone, @parking_area, @parking_slot), notice: 'Parking slot was successfully created.'
    else
      render :new
    end
  end

  # GET /zones/:zone_id/parking_areas/:parking_area_id/parking_slots/:id
  def show
  end

  # GET /zones/:zone_id/parking_areas/:parking_area_id/parking_slots/:id/edit
  def edit
    @parking_slot = @parking_area.parking_slots.find(params[:id])  # Fetch the specific parking slot
  end

  # PATCH/PUT /zones/:zone_id/parking_areas/:parking_area_id/parking_slots/:id
  def update
    @parking_slot = @parking_area.parking_slots.find(params[:id])  # Fetch the specific parking slot
    if @parking_slot.update(parking_slot_params)
      redirect_to zone_parking_area_parking_slot_path(@parking_area.zone, @parking_area, @parking_slot), notice: 'Parking slot was successfully updated.'
    else
      render :edit
    end
  end

  # DELETE /zones/:zone_id/parking_areas/:parking_area_id/parking_slots/:id
  def destroy
    @parking_slot.destroy
    redirect_to zone_parking_area_parking_slots_path(@parking_area.zone, @parking_area), notice: 'Parking slot was successfully deleted.'
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_parking_area
    @parking_area = ParkingArea.find(params[:parking_area_id])  # Fetch the parking area based on the ID in the URL
  end

  def set_parking_slot
    @parking_slot = @parking_area.parking_slots.find(params[:id])  # Fetch the specific parking slot
  end

  # Only allow a list of trusted parameters through.
  def parking_slot_params
    params.require(:parking_slot).permit(:slot_number, :available)
  end
end