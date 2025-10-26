require "rails_helper"

RSpec.describe ApplicationHelper, type: :helper do
  describe "#bootstrap_color" do
    context "when type is :notice" do
      it "returns 'success'" do
        expect(helper.bootstrap_color(:notice)).to eq("success")
      end
    end

    context "when type is :alert" do
      it "returns 'warning'" do
        expect(helper.bootstrap_color(:alert)).to eq("warning")
      end
    end

    context "when type is :error" do
      it "returns 'danger'" do
        expect(helper.bootstrap_color(:error)).to eq("danger")
      end
    end

    context "when type is unknown" do
      it "returns 'primary'" do
        expect(helper.bootstrap_color(:unknown)).to eq("primary")
      end
    end
  end
end
