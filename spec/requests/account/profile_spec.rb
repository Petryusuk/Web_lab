require "rails_helper"

RSpec.describe "Profile", type: :request do
  include_context :authorize_user

  describe "GET /profile" do
    it "returns a successful response" do
      get account_profile_path

      expect(response).to be_successful
    end
  end
end
