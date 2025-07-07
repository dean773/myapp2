require "application_system_test_case"

class AdminriesTest < ApplicationSystemTestCase
  setup do
    @adminry = adminries(:one)
  end

  test "visiting the index" do
    visit adminries_url
    assert_selector "h1", text: "Adminries"
  end

  test "should create adminry" do
    visit adminries_url
    click_on "New adminry"

    fill_in "Description", with: @adminry.description
    fill_in "Name", with: @adminry.name
    click_on "Create Adminry"

    assert_text "Adminry was successfully created"
    click_on "Back"
  end

  test "should update Adminry" do
    visit adminry_url(@adminry)
    click_on "Edit this adminry", match: :first

    fill_in "Description", with: @adminry.description
    fill_in "Name", with: @adminry.name
    click_on "Update Adminry"

    assert_text "Adminry was successfully updated"
    click_on "Back"
  end

  test "should destroy Adminry" do
    visit adminry_url(@adminry)
    accept_confirm { click_on "Destroy this adminry", match: :first }

    assert_text "Adminry was successfully destroyed"
  end
end
