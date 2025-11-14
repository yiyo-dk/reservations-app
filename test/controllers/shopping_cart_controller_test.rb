require "test_helper"

class ShoppingCartsControllerTest < ActionDispatch::IntegrationTest

  test "agregar producto al carrito" do
    reservation = reservations(:one)
    post add_item_shopping_cart_path, params: { reservation_id: reservation.id }
    assert_equal 1, session[:shopping_cart][reservation.id.to_s]
  end

  test "eliminar producto del carrito" do
    reservation = reservations(:one)
    post add_item_shopping_cart_path, params: { reservation_id: reservation.id }
    assert_equal 1, session[:shopping_cart][reservation.id.to_s]

    delete remove_item_shopping_cart_path, params: { product_id: reservation.id }
    assert_nil session[:shopping_cart][reservation.id.to_s]
  end

  test "vaciar carrito" do
    reservation1 = reservations(:one)
    reservation2 = reservations(:two)
    post add_item_shopping_cart_path, params: { reservation_id: reservation1.id }
    post add_item_shopping_cart_path, params: { reservation_id: reservation2.id }
    assert_equal 1, session[:shopping_cart][reservation1.id.to_s]
    assert_equal 1, session[:shopping_cart][reservation2.id.to_s]

    delete clear_shopping_cart_path
    assert_empty session[:shopping_cart]
  end

end
