require "test_helper"

class AdminriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @adminry = adminries(:one)
  end

  test "should get index" do
    get adminries_url
    assert_response :success
  end

  test "should get new" do
    get new_adminry_url
    assert_response :success
  end

  test "should create adminry" do
    assert_difference("Adminry.count") do
      post adminries_url, params: { adminry: { description: @adminry.description, name: @adminry.name } }
    end

    assert_redirected_to adminry_url(Adminry.last)
  end

  test "should show adminry" do
    get adminry_url(@adminry)
    assert_response :success
  end

  test "should get edit" do
    get edit_adminry_url(@adminry)
    assert_response :success
  end

  test "should update adminry" do
    patch adminry_url(@adminry), params: { adminry: { description: @adminry.description, name: @adminry.name } }
    assert_redirected_to adminry_url(@adminry)
  end

  test "should destroy adminry" do
    assert_difference("Adminry.count", -1) do
      delete adminry_url(@adminry)
    end

    assert_redirected_to adminries_url
  end
end
