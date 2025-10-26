require "rails_helper"

RSpec.describe "Seats", type: :request do
  let(:railway_train) { create(:railway_train) }
  let(:wagon) { create(:wagon, railway_train: railway_train) }
  let(:seat) { create(:seat, wagon: wagon) }

  include_context :authorize_user

  describe "GET /seats" do
    it "returns a successful response" do
      get account_seats_path

      expect(response).to be_successful
    end
  end

  describe "GET /seats/:id" do
    it "returns a successful response" do
      get account_seat_path(seat)

      expect(response).to be_successful
    end
  end

  describe "GET /seats/new" do
    it "returns a successful response" do
      get new_account_seat_path

      expect(response).to be_successful
    end

    context "when user is not admin" do
      before do
        user.update(role: :user)
      end

      it "returns an unsuccessful response when not authorized" do
        get new_account_seat_path

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("You are not authorized to access this section.")
      end
    end
  end

  describe "GET /seats/:id/edit" do
    it "returns a successful response" do
      get edit_account_seat_path(seat)

      expect(response).to be_successful
    end

    context "when the seat does not exist" do
      it "returns a 404 response" do
        get edit_account_seat_path(id: 9999)

        expect(response).to be_not_found
      end
    end
  end

  describe "POST /seats" do
    let(:valid_attributes) { attributes_for(:seat, wagon_id: wagon.id) }

    it "creates a new seat" do
      expect do
        post account_seats_path, params: { seat: valid_attributes }
      end.to change(Seat, :count).by(1)

      expect(response).to redirect_to(account_seat_path(Seat.last))
      expect(flash[:notice]).to eq("Seat was successfully created.")
    end

    context "with invalid attributes" do
      it "does not create a new seat and re-renders the form" do
        post account_seats_path, params: { seat: { number: nil }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "PATCH /seats/:id" do
    let(:valid_attributes) { { number: "Updated Seat" } }

    it "updates the seat and redirects to the seat page" do
      patch account_seat_path(seat), params: { seat: valid_attributes }

      expect(response).to redirect_to(account_seat_path(seat))
      expect(flash[:notice]).to eq("Seat was successfully updated.")
    end

    context "with invalid attributes" do
      it "does not update the seat and re-renders the form" do
        patch account_seat_path(seat), params: { seat: { number: nil }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /seats/:id" do
    it "destroys the seat and redirects to the seats index" do
      delete account_seat_path(seat)

      expect(response).to redirect_to(account_seats_path)
      expect(flash[:notice]).to eq("Seat was successfully destroyed.")
    end

    context "when the seat does not exist" do
      it "returns a 404 response" do
        delete account_seat_path(id: 9999)

        expect(response).to be_not_found
      end
    end

    context "when the seat cannot be destroyed" do
      before do
        allow_any_instance_of(Seat).to receive(:destroy).and_return(false)
      end

      it "redirects to the seats index with an alert" do
        delete account_seat_path(seat)

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("Failed to destroy seat")
      end
    end
  end
end
