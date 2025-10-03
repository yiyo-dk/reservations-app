class ShoppingCartsController < ApplicationController
  def show  
    session[:shopping_cart] = { "1" => 2, "2" => 1 } # test data
    @shopping_cart = session[:shopping_cart] || {}
  end

  def add_item
    session[:shopping_cart] ||= {}
    reservation_id = params[:reservation_id]

    # si ya existe el producto, incremento la cantidad
    session[:shopping_cart][reservation_id] ||= 0
    session[:shopping_cart][reservation_id] += 1

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to shopping_cart_path }
    end
  end

  def remove_item
    return unless session[:shopping_cart]

    product_id = params[:product_id]
    session[:shopping_cart].delete(product_id)
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to shopping_cart_path }
    end

  end

  def clear
    session[:shopping_cart] = {}
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to shopping_cart_path }
    end
  end
end
