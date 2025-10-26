require "rails_helper"

RSpec.describe "Home", type: :request do
  include_context :authorize_user

  describe "GET /" do
    it "returns a successful response" do
      get root_path

      expect(response).to be_successful
    end
  end

  describe "GET /about" do
    it "returns a successful response" do
      get about_path

      expect(response).to be_successful
    end
  end
end
