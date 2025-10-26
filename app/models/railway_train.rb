class RailwayTrain < ApplicationRecord
  belongs_to :origin, class_name: "Route"
  belongs_to :destination, class_name: "Route"

  has_many :wagons, dependent: :destroy
  has_many :seats, through: :wagons

  validates :name, presence: true
  validates :departure_time, presence: true
  validates :arrival_time, presence: true

  scope :random, -> { order("RANDOM()") }
end
