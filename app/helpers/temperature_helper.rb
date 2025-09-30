module TemperatureHelper
  # TODO: Add a way to convert between units.
  def temp(temperature, unit: "F")
    "#{temperature}°#{unit}"
  end
end
