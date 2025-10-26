class SeatsCreationService
  def initialize(wagon)
    @wagon = wagon
  end

  def call
    return false if @wagon.blank?

    @wagon.seat_count.times do |index|
      seat = @wagon.seats.new(
        number: index + 1,
        wagon: @wagon,
        price: @wagon.default_price,
        is_paid: false
      )

      unless seat.save
        @wagon.errors.add(:seats, "Failed to create seat number #{index + 1} for wagon #{@wagon.number}, train #{@wagon.railway_train.name}")
        return false
      end
    end
  end
end
