require "application_system_test_case"

class UsersTest < ApplicationSystemTestCase
  test "registering a user" do
    visit new_user_path

    fill_in "Username", with: "jarif"
    fill_in "Email", with: "jarif@example.com"
    fill_in "Password", with: "password123"

    click_on "Create User"

    assert_text "Successfully Registered"
  end
end
