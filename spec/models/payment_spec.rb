require "rails_helper"

RSpec.describe Payment, type: :model do
  let(:user) { create(:user) }
  let(:seat) { create(:seat) }
  let(:payment) { create(:payment, user: user, seats: [seat]) }

  describe "validations" do
    context "when valid attributes are provided" do
      it "is valid" do
        expect(payment).to be_valid
      end
    end
  end
end
