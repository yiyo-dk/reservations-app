require "test_helper"

class SuperAdminSessionControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get new_super_admin_sessions_url
    assert_response :success
  end

  test "create with valid credentials" do
    admin = SuperAdmin.create!(email: "admin@example.com", password: "password", password_confirmation: "password")

    post super_admin_sessions_path, params: { email: admin.email, password: "password" }
    assert_redirected_to super_admins_path

    follow_redirect!
    assert_response :success
  end

  test "create with invalid credentials renders new with error" do
    post super_admin_sessions_path, params: { email: "noone@example.com", password: "badpass" }
    assert_response :unprocessable_content
    assert_select "form"
  end

  test "destroy logs out and redirects to root" do
    admin = SuperAdmin.create!(email: "admin2@example.com", password: "pass", password_confirmation: "pass")
    post super_admin_sessions_path, params: { email: admin.email, password: "pass" }

    delete super_admin_sessions_path
    assert_redirected_to root_path
  end
end