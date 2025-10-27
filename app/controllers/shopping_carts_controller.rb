class ShoppingCartsController < ApplicationController
  def show  
    @shopping_cart = session[:shopping_cart] || {}
  end

  def add_item
    session[:shopping_cart] ||= {}
    reservation_id = params[:reservation_id].to_s
    logger.debug "Adding reservation #{reservation_id} to cart"

    session[:shopping_cart][reservation_id] ||= 1

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.update(
            "cart",
            partial: "shopping_carts/cart",
            locals: { shopping_cart: session[:shopping_cart], show_cart: true }
          ),
          turbo_stream.update(
            "flash",
            partial: "shared/flash",
            locals: { type: :success, message: "Agregado al carrito exitosamente" }
          )
        ]
      end
      format.html do
        redirect_to shopping_cart_path, notice: "Agregado al carrito exitosamente"
      end
    end
  end

  def remove_item
    return unless session[:shopping_cart]

    product_id = params[:product_id]
    session[:shopping_cart].delete(product_id)
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.update(
          "cart",
          partial: "shopping_carts/cart",
          locals: { shopping_cart: session[:shopping_cart], show_cart: true }
        )
      end
    format.html { redirect_to shopping_cart_path }
    end
  end

  def clear
    session[:shopping_cart] = {}
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.update(
          "cart",
          partial: "shopping_carts/cart",
          locals: { shopping_cart: session[:shopping_cart], show_cart: true }
        )
      end
    format.html { redirect_to shopping_cart_path }
    end
  end

  def checkout
    @shopping_cart = session[:shopping_cart] || {}
  end
end