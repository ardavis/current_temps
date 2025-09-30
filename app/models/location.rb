class Location < ApplicationRecord

  after_initialize :set_coords

  validates :address, :lat, :lon, presence: true

  def coordinates
    return [lat, lon] if lat.present? && lon.present?

    Geokit::Geocoders::GoogleGeocoder.geocode(address).ll.split(',')
  end
  # Returns the current temperature in Fahrenheit.
  def temperature
    current_weather.temp_f
  end

  def max_temperature
    current_weather.temp_max_f
  end

  def min_temperature
    current_weather.temp_min_f
  end

  def feels_like
    current_weather.feels_like_f
  end

  private

  def set_coords
    self.lat ||= coordinates.first
    self.lon ||= coordinates.last
  end

  def current_weather
    lat, lon = coordinates
    OPEN_WEATHER.current_weather(lat: lat, lon: lon).main
  end

end
