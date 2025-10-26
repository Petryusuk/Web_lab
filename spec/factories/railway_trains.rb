FactoryBot.define do
  factory :railway_train do
    name { Faker::Vehicle.make_and_model }
    departure_time { 1.hour.from_now }
    arrival_time { 2.hours.from_now }
    origin factory: [:route]
    destination factory: [:route]
  end
end
