require "test_helper"

class HostTest < ActiveSupport::TestCase
  test "should create host" do
    assert_difference("Host.count", 1) do
      Host.create!(hostname: "New Host", email: "new_host@example.com", password: "123456")
    end
  end

  test "should not create host without hostname" do
    assert_no_difference("Host.count") do
      assert_raises(ActiveRecord::RecordInvalid) do
        Host.create!(email: "new_host@example.com", password: "123456")
      end
    end
  end

  test "should not create host with invalid email format" do
    assert_no_difference("Host.count") do
      assert_raises(ActiveRecord::RecordInvalid) do
        Host.create!(hostname: "New Host", email: "invalid_email", password: "123456")
      end
    end
  end

  test "should not create host without password" do
    assert_no_difference("Host.count") do
      assert_raises(ActiveRecord::RecordInvalid) do
        Host.create!(hostname: "New Host", email: "new_host@example.com", password: nil)
      end
    end
  end
end