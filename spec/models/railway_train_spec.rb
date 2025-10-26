require "rails_helper"

RSpec.describe RailwayTrain, type: :model do
  let(:railway_train) { create(:railway_train) }
  let(:wagon) { create(:wagon, railway_train: railway_train) }
  let(:seat) { create(:seat, wagon: wagon) }

  describe "validations" do
    context "when valid attributes are provided" do
      it "is valid" do
        expect(railway_train).to be_valid
      end
    end
  end
end
