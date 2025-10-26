FactoryBot.define do
  factory :seat do
    number { Faker::Number.number(digits: 1) }
    price { Faker::Number.decimal(l_digits: 2) }
    wagon
  end
end
