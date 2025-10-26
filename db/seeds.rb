# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

admin = FactoryBot.create(:user, :admin)
editor = FactoryBot.create(:user, :editor)
FactoryBot.create_list(:user, 10)

FactoryBot.create_list(:railway_train, 10).each do |train|
  FactoryBot.create_list(:wagon, 3, railway_train: train).each do |wagon|
    10.times do |index|
      FactoryBot.create(:seat, wagon: wagon, number: index + 1)
    end
  end
end

from = Route.first
to   = Route.last

RailwayTrain.random.limit(4).each do |train|
  train.update(origin: from, destination: to)
end

Seat.random.limit(5).each do |seat|
  FactoryBot.create(:payment, user: admin, amount: seat.price, seats: [seat])
end
