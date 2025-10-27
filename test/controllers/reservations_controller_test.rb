require "test_helper"

class ReservationsControllerTest < ActionDispatch::IntegrationTest
  fixtures :users, :hosts, :reservations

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

  test "should patch confirm_reserve" do
    # iniciar sesión (before_action :require_login)
    post sessions_path, params: { email: users(:one).email, password: "password" }

    @user_reservation = UserReservation.create!(user: users(:one), reservation: reservations(:one), status: "pending")

    # ahora la ruta espera user_id en el path: /reservations/:id/confirm_reserve/:user_id
    patch confirm_reserve_reservation_path(reservations(:one), users(:one).id)

    assert_response :redirect
    follow_redirect!
    assert_response :success
    updated_user_reservation = UserReservation.find_by(user: users(:one), reservation: reservations(:one))

    assert_equal "confirmed", updated_user_reservation.status, "La reserva no fue confirmada correctamente"
  end
end
