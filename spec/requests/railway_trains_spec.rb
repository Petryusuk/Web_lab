require "rails_helper"

RSpec.describe "RailwayTrains", type: :request do
  let!(:railway_trains) { create_list(:railway_train, 3) }

  include_context :authorize_user

  describe "GET /index" do
    it "returns a successful response" do
      get railway_trains_path

      expect(response).to be_successful
      expect(response.body).to include("3 found")
    end

    context "with params" do
      it "returns a successful response with params" do
        get railway_trains_path, params: { from: RailwayTrain.first.origin.id, to: RailwayTrain.first.destination.id }

        expect(response).to be_successful
        expect(response.body).to include(RailwayTrain.first.name)
        expect(response.body).not_to include(RailwayTrain.last.name)
      end
    end
  end

  describe "GET /show" do
    let(:railway_train) { railway_trains.first }

    it "returns a successful response" do
      get railway_train_path(railway_train)

      expect(response).to be_successful
      expect(response.body).to include(railway_train.name)
    end

    context "when the railway train does not exist" do
      it "returns a 404 response" do
        get railway_train_path(id: 9999)

        expect(response).to be_not_found
      end
    end
  end

  describe "GET /new" do
    it "returns a successful response" do
      get new_railway_train_path

      expect(response).to be_successful
    end

    context "when user is not admin" do
      before do
        user.update(role: :user)
      end

      it "returns an unsuccessful response when not authorized" do
        get new_railway_train_path

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("You are not authorized to access this section.")
      end
    end
  end

  describe "GET /edit" do
    it "returns a successful response" do
      get edit_railway_train_path(railway_trains.first)

      expect(response).to be_successful
    end
  end

  describe "POST /create" do
    let(:valid_attributes) { attributes_for(:railway_train) }

    it "creates a new railway train" do
      post railway_trains_path, params: {
        railway_train: valid_attributes.merge(
          origin_id: railway_trains.first.origin.id,
          destination_id: railway_trains.first.destination.id
        )
      }

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Railway train was successfully created.")
    end

    context "with invalid attributes" do
      it "does not create a new railway train" do
        post railway_trains_path, params: { railway_train: { name: "" }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "PATCH /update" do
    let(:railway_train) { railway_trains.first }
    let(:valid_attributes) { attributes_for(:railway_train) }

    it "updates the railway train" do
      patch railway_train_path(railway_train), params: {
        railway_train: valid_attributes.merge(
          origin_id: railway_trains.first.origin.id,
          destination_id: railway_trains.first.destination.id
        )
      }

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Railway train was successfully updated.")
    end

    context "with invalid attributes" do
      it "does not update the railway train" do
        patch railway_train_path(railway_train), params: { railway_train: { name: "" }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    let(:railway_train) { railway_trains.first }

    it "destroys the railway train" do
      delete railway_train_path(railway_train)

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Railway train was successfully destroyed.")
    end

    context "when the railway train does not exist" do
      it "returns a 404 response" do
        delete railway_train_path(id: 9999)

        expect(response).to be_not_found
      end
    end

    context "when the railway train cannot be destroyed" do
      before do
        allow_any_instance_of(RailwayTrain).to receive(:destroy).and_return(false)
      end

      it "returns an alert message" do
        delete railway_train_path(railway_train)

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("Failed to destroy railway train")
      end
    end
  end
end
