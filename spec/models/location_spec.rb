require 'rails_helper'

RSpec.describe Location, type: :model do

  let(:address) { "Kettering University, Flint, MI 48504" }
  let(:lat) { 43.0125473 }
  let(:lon) { -83.7126198 }
  let(:zip) { '48504' }
  let(:expected_temperature) { 98.7 }
  let(:expected_feels_like) { 99.9 }
  let(:expected_max_temperature) { 100.0 }
  let(:expected_min_temperature) { 98.0 }
  let(:current_weather) { double(temp_f: expected_temperature,
                                 feels_like_f: expected_feels_like,
                                 temp_max_f: expected_max_temperature,
                                 temp_min_f: expected_min_temperature) }

  subject(:location) { FactoryBot.build(:location, address: address) }

  before do
    allow(Geokit::Geocoders::GoogleGeocoder).to receive(:geocode).with(anything).and_return(double(ll: "#{lat},#{lon}", zip: zip))
  end

  it "has a valid factory" do
    loc = FactoryBot.build(:location)
    expect(loc).to be_valid
  end

  it "sets the metadata for lat/lon/zip on validation" do
    loc = FactoryBot.build(:location, address: "Somewhere else", lat: nil, lon: nil, zip: nil)
    expect { loc.valid? }
      .to change { loc.lat }.from(nil).to(43.0125473)
      .and change { loc.lon }.from(nil).to(-83.7126198)
  end

  describe "weather" do
    before do
      expect(OPEN_WEATHER).to receive(:current_weather).with(lat: lat, lon: lon).and_return(double(main: current_weather))
    end

    its(:temperature) { is_expected.to eq(expected_temperature) }
    its(:feels_like) { is_expected.to eq(expected_feels_like) }
    its(:max_temperature) { is_expected.to eq(expected_max_temperature) }
    its(:min_temperature) { is_expected.to eq(expected_min_temperature) }
  end
end
