class CreateWagonWithSeatsService
  def initialize(wagon)
    @wagon = wagon
  end

  def call
    ActiveRecord::Base.transaction do
      raise ActiveRecord::Rollback if !@wagon.save || !SeatsCreationService.new(@wagon).call

      @wagon
    end
  end
end
