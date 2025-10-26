class SeatsUpdateService
  def initialize(payment)
    @payment = payment
  end

  def call
    return false if @payment.blank?

    ActiveRecord::Base.transaction do
      @payment.seats.each do |seat|
        unless seat.update(is_paid: true)
          raise ActiveRecord::Rollback
        end
      end
    end

    true
  end
end
