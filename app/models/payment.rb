class Payment < ApplicationRecord
  belongs_to :user

  has_many :seats, dependent: :nullify

  validates :amount, presence: true, numericality: { greater_than: 0 }

  enum :status, { pending: 0, completed: 1, failed: 2 }

  scope :ordered, -> { order(created_at: :desc) }

  def update_with_seats
    UpdatePaymentWithSeatsService.new(self).call
  end
end
