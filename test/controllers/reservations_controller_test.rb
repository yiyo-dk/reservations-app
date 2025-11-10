require "test_helper"

class ReservationsControllerTest < ActionDispatch::IntegrationTest
  fixtures :users, :hosts, :reservations, :user_reservations

  test "should post reserve" do
    post sessions_path, params: { email: users(:one).email, password: "password" } 

    post reserve_reservation_path(reservations(:one))
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "should post reserve_shopping_cart" do
    # Simula el inicio de sesión
    post sessions_path, params: { email: users(:one).email, password: "password" }

    @controller = nil # Asegúrate de que la sesión se configure correctamente
    post reserve_shopping_cart_reservations_path do
      session[:shopping_cart] = { reservations(:one).id => 1, reservations(:two).id => 1 }
    end

    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "update_date should expect login" do
    reservation = reservations(:one)

    patch update_date_reservation_path(reservation.id)
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "should destroy as host" do
    post host_session_path, params: { email: hosts(:chanchoman).email, password: "123456" }
    reservation = reservations(:two)

    assert_difference("Reservation.count", -1) do
      delete reservation_path(reservation.id)
    end

    assert_redirected_to host_reservations_path
  end

  test "shouldn't destroy as user" do
    post sessions_path, params: { email: users(:one).email, password: "password" }
    reservation = reservations(:two)

    assert_no_difference("Reservation.count") do
      delete reservation_path(reservation.id)
    end
  end

  test "shouldn't cancel reserve if not found" do
    post host_session_path, params: { email: hosts(:chanchoman).email, password: "123456" }
    patch cancel_reserve_reservation_path(9999, user_reservation_id: 9999)
    assert_response :not_found
  end

test "should patch cancel reserve" do
  post host_session_path, params: { email: hosts(:chanchoman).email, password: "123456" }
  reservation = reservations(:one)
  user_reservation = UserReservation.create!(user: users(:one), reservation: reservation, status: "pending")
  patch cancel_reserve_reservation_path(reservation.id, user_reservation_id: user_reservation.id)
  assert_response :redirect
  follow_redirect!
  assert_response :success
end

  # test "should patch confirm_reserve" do
  #   # iniciar sesión (before_action :require_login)
  #   post sessions_path, params: { email: users(:one).email, password: "password" }

  #   @reservation = reservations(:one)
  #   @user_reservation = UserReservation.create!(user: users(:one), reservation: @reservation, status: "pending")

  #   patch confirm_reserve_reservation_path(@reservation.id, user_reservation_id: @user_reservation.id)

  #   assert_response :redirect
  #   follow_redirect!
  #   assert_response :success
  #   updated_user_reservation = UserReservation.find_by(user: users(:one), reservation: @reservation)

  #   assert_equal "confirmed", updated_user_reservation.status, "La reserva no fue confirmada correctamente"
  # end
end
