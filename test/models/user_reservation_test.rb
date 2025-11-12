require "test_helper"

class UserReservationTest < ActiveSupport::TestCase
  fixtures :users, :hosts, :reservations, :user_reservations

  test "should create user reservation" do
    user = users(:one)
    reservation = reservations(:one)

    assert_difference("UserReservation.count", 1) do
      UserReservation.create!(user: user, reservation: reservation, status: "confirmed")
    end
  end

  test "should not create user reservation without user" do
    reservation = reservations(:one)

    assert_no_difference("UserReservation.count") do
      assert_raises(ActiveRecord::RecordInvalid) do
        UserReservation.create!(reservation: reservation, status: "confirmed")
      end
    end
  end

  test "should not create user reservation without reservation" do
    user = users(:one)

    assert_no_difference("UserReservation.count") do
      assert_raises(ActiveRecord::RecordInvalid) do
        UserReservation.create!(user: user, status: "confirmed")
      end
    end
  end

  test "should not create user reservation with invalid status" do
    user = users(:one)
    reservation = reservations(:one)

    assert_no_difference("UserReservation.count") do
      assert_raises(ArgumentError) do
        UserReservation.create!(user: user, reservation: reservation, status: "invalid_status")
      end
    end
  end

  test "should not create user reservation without status" do
    user = users(:one)
    reservation = reservations(:one)

    assert_no_difference("UserReservation.count") do
      assert_raises(ActiveRecord::RecordInvalid) do
        UserReservation.create!(user: user, reservation: reservation, status: nil)
      end
    end
  end
end
