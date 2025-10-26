RSpec.shared_context :authorize_user do
  let(:user) { create(:user, :admin) }

  before { sign_in user }
end
