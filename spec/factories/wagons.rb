FactoryBot.define do
  factory :wagon do
    number { Faker::Number.number(digits: 2) }
    seat_count { Faker::Number.between(from: 10, to: 50) }
    default_price { Faker::Commerce.price(range: 10.0..100.0) }
    railway_train
  end
end
