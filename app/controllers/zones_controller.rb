class ZonesController < ApplicationController
  def index
    @zones = Zone.all
  end
  
  def show
    @zone = Zone.find(params[:id])
  end
  
  def new
    @zone = Zone.new
  end
  
  def create
    @zone = Zone.new(zone_params)
    if @zone.save
      redirect_to @zone
    else
      render :new
    end
  end

  private

  def zone_params
    params.require(:zone).permit(:name)
  end
end