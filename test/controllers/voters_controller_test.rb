require "test_helper"

class VotersControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get voters_new_url
    assert_response :success
  end

  test "should get create" do
    get voters_create_url
    assert_response :success
  end

  test "should get login_form" do
    get voters_login_form_url
    assert_response :success
  end

  test "should get login" do
    get voters_login_url
    assert_response :success
  end

  test "should get authenticate" do
    get voters_authenticate_url
    assert_response :success
  end
end
