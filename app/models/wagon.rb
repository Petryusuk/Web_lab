class Wagon < ApplicationRecord
  belongs_to :railway_train

  has_many :seats, dependent: :destroy

  validates :number, presence: true
  validates :seat_count, presence: true, numericality: { only_integer: true, greater_than: 0 }

  def save_with_seats
    CreateWagonWithSeatsService.new(self).call
  end
end
