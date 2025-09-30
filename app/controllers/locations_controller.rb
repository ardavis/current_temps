class LocationsController < ApplicationController
  def show

  end

  def new

  end

  def create

  end

  private

  def location_params
    params.expect(:location).permit(:address)
  end
end