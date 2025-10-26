require "rails_helper"

RSpec.describe Wagon, type: :model do
  let(:wagon) { create(:wagon) }
  let!(:railway_train) { create(:railway_train) }
  let(:wagon_build) { build(:wagon, railway_train: railway_train) }

  describe "validations" do
    context "when valid attributes are provided" do
      it "is valid" do
        expect(wagon).to be_valid
      end
    end
  end
end
