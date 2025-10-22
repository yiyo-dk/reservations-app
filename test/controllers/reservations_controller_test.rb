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
end
