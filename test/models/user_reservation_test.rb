require "test_helper"

class UserReservationTest < ActiveSupport::TestCase
  fixtures :users, :hosts, :reservations, :user_reservations

  test "Should not save with wrong status" do
    user_reservation = UserReservation.new(user: users(:one), reservation: reservations(:one), status: "invalid")
    assert_not user_reservation.save, "Saved the user reservation with an invalid status"
  end

  test "Should save with valid attributes" do
    user_reservation = UserReservation.new(user: users(:one), reservation: reservations(:one), status: "pending")
    assert user_reservation.save, "Failed to save the user reservation with valid attributes"
  end

  test "Should confirm a pending reservation" do
    user_reservation = UserReservation.new(user: users(:one), reservation: reservations(:one), status: "invalid")
    user_reservation.status = "confirmed"
    assert user_reservation.save, "Failed to update the reservation status to confirmed"
  end
end
