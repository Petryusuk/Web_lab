class Seat < ApplicationRecord
  belongs_to :wagon
  belongs_to :user, optional: true
  belongs_to :payment, optional: true

  has_one :railway_train, through: :wagon

  validates :number, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validate :seat_has_payment, on: :update

  scope :random, -> { order("RANDOM()") }

  private

  def seat_has_payment
    if payment_id_changed? && payment_id_was.present?
      errors.add(:base, "Seat cannot be reassigned to a different payment.")
    end
  end
end
