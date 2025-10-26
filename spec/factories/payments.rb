FactoryBot.define do
  factory :payment do
    amount { Faker::Number.decimal(l_digits: 2) }
    status { :pending }
    user

    trait :completed do
      status { :completed }
    end
  end
end
