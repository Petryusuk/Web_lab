require "rails_helper"

RSpec.describe "Payments", type: :request do
  include_context :authorize_user

  describe "GET /account/payment/:id" do
    let(:payment) { create(:payment) }

    it "returns a successful response" do
      get account_payment_path(payment)

      expect(response).to be_successful
    end

    context "when the payment does not exist" do
      it "returns a 404 response" do
        get account_payment_path(id: 9999)

        expect(response).to be_not_found
      end
    end
  end

  describe "DELETE /account/payment/:id" do
    let(:payment) { create(:payment) }

    it "deletes the payment and redirects to payments index" do
      delete account_payment_path(payment)

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Payment was successfully destroyed")
    end

    context "when the payment does not exist" do
      it "returns a 404 response" do
        delete account_payment_path(id: 9999)

        expect(response).to be_not_found
      end
    end

    context "when the payment cannot be deleted" do
      before do
        allow_any_instance_of(Payment).to receive(:destroy).and_return(false)
      end

      it "returns an unsuccessful response" do
        delete account_payment_path(payment)

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("Failed to destroy payment")
      end
    end
  end

  describe "POST /account/payments/pay_for_seats" do
    let(:railway_train) { create(:railway_train) }
    let(:wagon) { create(:wagon, railway_train: railway_train) }
    let(:payment) { create(:payment) }
    let(:seat) { create(:seat, wagon: wagon, payment: payment) }
    let(:user) { create(:user) }

    before do
      sign_in user
    end

    it "updates the seat with payment information" do
      post account_payment_pay_for_seats_path(payment)

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("You paid for the seats successfully")
    end

    it "returns an unsuccessful response when payment fails" do
      allow_any_instance_of(Payment).to receive(:update_with_seats).and_return(false)

      post account_payment_pay_for_seats_path(payment)

      expect(flash[:alert]).to eq("Failed to pay for the seats")
    end
  end

  describe "POST /account/payments/cancel_seat" do
    let!(:railway_train) { create(:railway_train) }
    let!(:wagon) { create(:wagon, railway_train: railway_train) }
    let!(:payment) { create(:payment) }
    let!(:seats) { create_list(:seat, 3, wagon: wagon, payment: payment) }

    it "cancels a seat and updates the payment" do
      post account_payment_cancel_seat_path(payment), params: { seat_id: seats.first.id, payment_id: payment.id }

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("You canceled the seat successfully")
    end

    it "returns an unsuccessful response when seat cancellation fails" do
      allow_any_instance_of(Payment).to receive(:save).and_return(false)

      post account_payment_cancel_seat_path(payment), params: { seat_id: seats.first.id, payment_id: payment.id }

      expect(response).to be_redirect
      expect(flash[:alert]).to eq("Failed to cancel the seat")
    end
  end
end
