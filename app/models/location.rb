class Location < ApplicationRecord

  before_validation :set_metadata

  validates :address, :lat, :lon, :zip, presence: true

  # Returns the current temperature in Fahrenheit.
  def temperature = current_weather[:temperature]
  def max_temperature = current_weather[:max_temperature]
  def min_temperature = current_weather[:min_temperature]
  def feels_like = current_weather[:feels_like]

  private

  def set_metadata
    return if lat.present? && lon.present? && zip.present?

    geo_info = Geokit::Geocoders::GoogleGeocoder.geocode(address)
    self.lat, self.lon = geo_info.ll.split(",")
    self.zip = geo_info.zip
  end

  def current_weather
    Rails.cache.fetch(zip, expires_in: 30.minutes) do
      data = fetch_open_weather_data
      {
        temperature: data.temp_f,
        max_temperature: data.temp_max_f,
        min_temperature: data.temp_min_f,
        feels_like: data.feels_like_f
      }
    end
  end

  def fetch_open_weather_data
    OPEN_WEATHER.current_weather(lat: lat, lon: lon).main
  end

end
