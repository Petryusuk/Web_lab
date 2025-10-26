FactoryBot.define do
  factory :user do
    email { Faker::Internet.email }
    password { "password" }
    role { :user }

    trait :admin do
      role { :admin }
    end

    trait :editor do
      role { :editor }
    end
  end
end
