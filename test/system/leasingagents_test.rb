require "application_system_test_case"

class LeasingagentsTest < ApplicationSystemTestCase
  setup do
    @leasingagent = leasingagents(:one)
  end

  test "visiting the index" do
    visit leasingagents_url
    assert_selector "h1", text: "Leasingagents"
  end

  test "creating a Leasingagent" do
    visit leasingagents_url
    click_on "New Leasingagent"

    fill_in "Agent", with: @leasingagent.agent_id
    fill_in "Email", with: @leasingagent.email
    fill_in "Name", with: @leasingagent.name
    fill_in "Password", with: @leasingagent.password
    fill_in "Phone number", with: @leasingagent.phone_number
    click_on "Create Leasingagent"

    assert_text "Leasingagent was successfully created"
    click_on "Back"
  end

  test "updating a Leasingagent" do
    visit leasingagents_url
    click_on "Edit", match: :first

    fill_in "Agent", with: @leasingagent.agent_id
    fill_in "Email", with: @leasingagent.email
    fill_in "Name", with: @leasingagent.name
    fill_in "Password", with: @leasingagent.password
    fill_in "Phone number", with: @leasingagent.phone_number
    click_on "Update Leasingagent"

    assert_text "Leasingagent was successfully updated"
    click_on "Back"
  end

  test "destroying a Leasingagent" do
    visit leasingagents_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Leasingagent was successfully destroyed"
  end
end
