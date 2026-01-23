class ParkingAreasController < ApplicationController
  before_action :set_zone, only: [:index, :new, :create, :show, :edit, :update, :destroy]
  before_action :set_parking_area, only: [:show, :edit, :update, :destroy]

  # GET /zones/:zone_id/parking_areas
  def index
    @parking_areas = @zone.parking_areas
  end

  # GET /zones/:zone_id/parking_areas/new
  def new
    @parking_area = @zone.parking_areas.build
  end

  # POST /zones/:zone_id/parking_areas
  def create
    @parking_area = @zone.parking_areas.build(parking_area_params)
    if @parking_area.save
      redirect_to zone_parking_area_path(@zone, @parking_area), notice: 'Parking area was successfully created.'
    else
      render :new
    end
  end

  # GET /zones/:zone_id/parking_areas/:id
  def show
  end

  # GET /zones/:zone_id/parking_areas/:id/edit
  def edit
  end

  # PATCH/PUT /zones/:zone_id/parking_areas/:id
  def update
    if @parking_area.update(parking_area_params)
      redirect_to zone_parking_area_path(@zone, @parking_area), notice: 'Parking area was successfully updated.'
    else
      render :edit
    end
  end

  # DELETE /zones/:zone_id/parking_areas/:id
  def destroy
    @parking_area.destroy
    redirect_to zone_parking_areas_path(@zone), notice: 'Parking area was successfully deleted.'
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_zone
    @zone = Zone.find(params[:zone_id])
  end

  def set_parking_area
    @parking_area = @zone.parking_areas.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def parking_area_params
    params.require(:parking_area).permit(:name)
  end
end