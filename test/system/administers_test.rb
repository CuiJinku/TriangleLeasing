require "application_system_test_case"

class AdministersTest < ApplicationSystemTestCase
  setup do
    @administer = administers(:one)
  end

  test "visiting the index" do
    visit administers_url
    assert_selector "h1", text: "Administers"
  end

  test "creating a Administer" do
    visit administers_url
    click_on "New Administer"

    fill_in "Admin", with: @administer.admin_id
    fill_in "Email", with: @administer.email
    fill_in "Name", with: @administer.name
    fill_in "Password", with: @administer.password
    fill_in "Phone number", with: @administer.phone_number
    click_on "Create Administer"

    assert_text "Administer was successfully created"
    click_on "Back"
  end

  test "updating a Administer" do
    visit administers_url
    click_on "Edit", match: :first

    fill_in "Admin", with: @administer.admin_id
    fill_in "Email", with: @administer.email
    fill_in "Name", with: @administer.name
    fill_in "Password", with: @administer.password
    fill_in "Phone number", with: @administer.phone_number
    click_on "Update Administer"

    assert_text "Administer was successfully updated"
    click_on "Back"
  end

  test "destroying a Administer" do
    visit administers_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Administer was successfully destroyed"
  end
end
