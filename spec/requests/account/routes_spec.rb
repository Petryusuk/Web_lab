require "rails_helper"

RSpec.describe "Routes", type: :request do
  let!(:routes) { create_list(:route, 3) }

  include_context :authorize_user

  describe "GET /index" do
    it "returns a successful response" do
      get account_routes_path

      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    let(:route) { routes.first }

    it "returns a successful response" do
      get account_route_path(route)

      expect(response).to be_successful
      expect(response.body).to include(route.title)
    end

    context "when the route does not exist" do
      it "returns a 404 response" do
        get account_route_path(id: 9999)

        expect(response).to be_not_found
      end
    end
  end

  describe "GET /new" do
    it "returns a successful response" do
      get new_account_route_path

      expect(response).to be_successful
    end
  end

  describe "GET /edit" do
    let(:route) { routes.first }

    it "returns a successful response" do
      get edit_account_route_path(route)

      expect(response).to be_successful
    end

    context "when the route does not exist" do
      it "returns a 404 response" do
        get edit_account_route_path(id: 9999)

        expect(response).to be_not_found
      end
    end
  end

  describe "POST /create" do
    let(:valid_attributes) { attributes_for(:route) }

    it "creates a new route and redirects to the show page" do
      post account_routes_path, params: { route: valid_attributes }

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Route was successfully created.")
    end

    context "with invalid attributes" do
      it "renders the new template with errors" do
        post account_routes_path, params: { route: { title: "" }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "PATCH /update" do
    let(:route) { routes.first }
    let(:valid_attributes) { { title: "Updated Route" } }

    it "updates the route and redirects to the show page" do
      patch account_route_path(route), params: { route: valid_attributes }

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Route was successfully updated.")
      expect(route.reload.title).to eq("Updated Route")
    end

    context "with invalid attributes" do
      it "renders the edit template with errors" do
        patch account_route_path(route), params: { route: { title: "" }}

        expect(response).to be_unprocessable
      end
    end
  end

  describe "DELETE /destroy" do
    let(:route) { routes.first }

    it "destroys the route and redirects to the index page" do
      delete account_route_path(route)

      expect(response).to be_redirect
      expect(flash[:notice]).to eq("Route was successfully destroyed.")
    end

    context "when the route does not exist" do
      it "redirects with an alert message" do
        delete account_route_path(id: 9999)

        expect(response).to be_not_found
      end
    end

    context "when failed to destroy the route" do
      before do
        allow_any_instance_of(Route).to receive(:destroy).and_return(false)
      end

      it "redirects with an alert message" do
        delete account_route_path(route)

        expect(response).to be_redirect
        expect(flash[:alert]).to eq("Failed to destroy route")
      end
    end
  end
end
