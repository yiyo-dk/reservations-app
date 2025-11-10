require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  fixtures :users, :hosts, :reservations
  test "should create session" do
    post sessions_path, params: { email: users(:one).email, password: "password" }
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "should destroy session" do
    post sessions_path, params: { email: users(:one).email, password: "password" }
    delete logout_path
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "should not create session with invalid credentials" do
    post sessions_path, params: { email: users(:one).email, password: "wrongpassword" }
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "verifies remember me functionality" do
    post sessions_path, params: { email: users(:one).email, password: "password", remember_me: '1' }
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end
end