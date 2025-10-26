require "rails_helper"

RSpec.describe Route, type: :model do
  let(:route) { create(:route) }

  describe "validations" do
    context "when valid attributes are provided" do
      it "is valid" do
        expect(route).to be_valid
      end
    end
  end
end
