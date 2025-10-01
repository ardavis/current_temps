FactoryBot.define do
  factory :location do
    address { "Kettering University, Flint, MI 48504" }
    lat { 43.0125473 }
    lon { -83.7126198 }
    zip { '48504' }
  end
end
