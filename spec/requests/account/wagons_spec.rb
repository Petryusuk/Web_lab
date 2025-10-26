require "rails_helper"

RSpec.describe "Wagons", type: :request do
  let!(:railway_train) { create(:railway_train) }
  let!(:wagon) { create(:wagon, railway_train: railway_train) }

  include_context :authorize_user

  describe "GET /wagons" do
    it "returns a successful response" do
      get account_wagons_path

      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    it "returns a successful response" do
      get account_wagon_path(wagon)

      expect(response).to be_successful
    end

    context "when the wagon does not exist" do
      it "returns a 404 response" do
        get account_wagon_path(id: 9999)

        expect(response).to be_not_found
      end
    end
  end

  describe "GET /new" do
    it "returns a successful response" do
      get new_account_wagon_path

      expect(response).to be_successful
    end

    context "when user is not admin" do
      before do
        user.update(role: :user)
      end

      it "returns an unsuccessful response when not authorized" do
        get new_account_wagon_path

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("You are not authorized to access this section.")
      end
    end
  end

  describe "GET /edit" do
    it "returns a successful response" do
      get edit_account_wagon_path(wagon)

      expect(response).to be_successful
    end

    context "when the wagon does not exist" do
      it "returns a 404 response" do
        get edit_account_wagon_path(id: 9999)

        expect(response).to be_not_found
      end
    end
  end

  describe "POST /create" do
    let(:valid_attributes) { attributes_for(:wagon) }

    it "creates a new wagon and redirects to the wagon page" do
      post account_wagons_path, params: { wagon: valid_attributes.merge(railway_train_id: railway_train.id) }

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Wagon was successfully created.")
    end

    context "when the wagon creation fails" do
      it "renders the new template with an error" do
        post account_wagons_path, params: { wagon: { number: "" }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "PATCH /update" do
    let(:valid_attributes) { attributes_for(:wagon) }

    it "updates the wagon and redirects to the wagon page" do
      patch account_wagon_path(wagon), params: { wagon: valid_attributes }

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Wagon was successfully updated.")
    end

    context "when the wagon update fails" do
      it "renders the edit template with an error" do
        patch account_wagon_path(wagon), params: { wagon: { number: "" }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    it "destroys the wagon and redirects to the wagons index" do
      delete account_wagon_path(wagon)

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Wagon was successfully destroyed.")
    end

    context "when the wagon does not exist" do
      it "returns a 404 response" do
        delete account_wagon_path(id: 9999)

        expect(response).to be_not_found
      end
    end

    context "when the wagon cannot be destroyed" do
      before do
        allow_any_instance_of(Wagon).to receive(:destroy).and_return(false)
      end

      it "redirects to the wagons index with an error" do
        delete account_wagon_path(wagon)

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("Failed to destroy wagon")
      end
    end
  end
end
