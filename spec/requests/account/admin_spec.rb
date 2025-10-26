require "rails_helper"

RSpec.describe "Admin", type: :request do
  include_context :authorize_user

  describe "GET /admin" do
    it "returns a successful response" do
      get account_admin_index_path

      expect(response).to be_successful
    end

    context "when user is not admin" do
      before do
        user.update(role: :user)
      end

      it "returns an unsuccessful response when not authorized" do
        get account_admin_index_path

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("You are not authorized to access this section.")
      end
    end
  end
end
