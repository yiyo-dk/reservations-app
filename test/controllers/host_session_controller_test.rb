require "test_helper"

class HostSessionControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get host_session_new_url
    assert_response :success
  end

  test "should get create" do
    get host_session_create_url
    assert_response :success
  end

  test "should get destroys" do
    get host_session_destroys_url
    assert_response :success
  end
end
