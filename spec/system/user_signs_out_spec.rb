# frozen_string_literal: true

require "spec_helper"

# This needs a real browser: rack_test follows `data-method` links by itself, whether or not any javascript would.
RSpec.describe "Signing out", :js do
  specify "User signs out via the sign out link" do
    create(:user, name: "joe", email: "joe@example.com")
    visit main_app.new_user_session_path
    fill_in "name", with: "joe"
    click_button "Sign in"
    expect(page).to have_text("Sign out")

    click_on "Sign out"

    expect(page).to have_text("Signed out.")
    expect(page).to have_link("Sign in")
  end
end
