class LocationsController < ApplicationController
  def show
    @location = Location.find(params[:id])
    @cached = Rails.cache.read(@location.zip)
  end

  def new
    @location = Location.new
  end

  def create
    @location = Location.new(location_params)

    # Run the validations (and callbacks) on the new location and then check
    # if another location with the same coords exists, if so, simply redirect to that instead of saving a new one.
    existing_location = @location.valid? && Location.find_by(lat: @location.lat, lon: @location.lon)
    if existing_location.present?
      redirect_to existing_location
    else
      if @location.save
        redirect_to @location, notice: "Location Registered! Check your temps!"
      else
        render :new
      end
    end


  end

  private

  def location_params
    params.expect(location: [:address])
  end
end