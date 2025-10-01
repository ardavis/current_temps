require 'rails_helper'

RSpec.feature "Location Temperature Checking", type: :feature do

  let(:lat) { 28.5743572 }
  let(:lon) { -80.6520371 }
  let(:zip) { '32899' }
  let(:expected_temperature) { 98.7 }
  let(:expected_feels_like) { 99.9 }
  let(:expected_max_temperature) { 100.0 }
  let(:expected_min_temperature) { 98.0 }
  let(:current_weather) { double(temp_f: expected_temperature,
                                 feels_like_f: expected_feels_like,
                                 temp_max_f: expected_max_temperature,
                                 temp_min_f: expected_min_temperature) }

  # Prevent real API usages
  before do
    allow(Geokit::Geocoders::GoogleGeocoder).to receive(:geocode).with(anything).and_return(double(ll: "#{lat},#{lon}", zip: zip))
    expect(OPEN_WEATHER).to receive(:current_weather).with(lat: lat, lon: lon).and_return(double(main: current_weather))
  end

  scenario "User can enter their address and see the temperature information" do
    visit root_path
    fill_in "Address", with: "Kennedy Space Center"
    click_button "Get My Weather"

    expect(page).to have_content "Location Registered! Check your temps!"
    expect(page).to have_content "Kennedy Space Center"
    expect(page).to have_content "Latitude: 28.5743572"
    expect(page).to have_content "Longitude: -80.6520371"
    expect(page).to have_content "#{expected_temperature}°F (Feels like #{expected_feels_like}°F)"
    expect(page).to_not have_content "Retrieved earlier for 32899"
  end
end