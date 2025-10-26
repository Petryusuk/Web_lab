require "rails_helper"

RSpec.describe Seat, type: :model do
  let(:seat) { create(:seat) }

  describe "validations" do
    context "when valid attributes are provided" do
      it "is valid" do
        expect(seat).to be_valid
      end
    end
  end
end
