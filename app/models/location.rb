class Location < ApplicationRecord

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

  def coordinates
    Geokit::Geocoders::GoogleGeocoder.geocode(address).ll.split(',')
  end

  def current_weather
    lat, lon = coordinates
    OPEN_WEATHER.current_weather(lat: lat, lon: lon).main
  end

end
