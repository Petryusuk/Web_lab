FactoryBot.define do
  factory :route do
    title { Faker::Address.street_name }
  end
end
