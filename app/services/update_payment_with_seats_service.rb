class UpdatePaymentWithSeatsService
  def initialize(payment)
    @payment = payment
  end

  def call
    ActiveRecord::Base.transaction do
      updated       = @payment.update(status: "completed")
      seats_updated = SeatsUpdateService.new(@payment).call

      unless updated && seats_updated
        raise ActiveRecord::Rollback
      end

      @payment
    end
  end
end
