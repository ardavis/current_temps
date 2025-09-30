class LocationsController < ApplicationController
  def show
    @location = Location.find(params[:id])
  end

  def new
    @location = Location.new
  end

  def create
    @location = Location.new(location_params)
    if @location.save
      redirect_to @location, notice: "Location Registered! Check your temps!"
    else
      render :new
    end
  end

  private

  def location_params
    params.expect(location: [:address])
  end
end