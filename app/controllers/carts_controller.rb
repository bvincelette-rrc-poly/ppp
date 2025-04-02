class CartsController < ApplicationController
  def show
    @cart_items = cart_items
  end

  def update
    session[:cart] = params[:cart].permit!.to_h.transform_keys(&:to_s) if params[:cart]
    redirect_to carts_path, notice: "Cart updated successfully!"
  end

  def checkout
    cart_items.each do |item|
      product = item[:product]
      quantity = item[:quantity]
      if product.stock < quantity
        redirect_to carts_path, alert: "Not enough stock for #{product.name}!"
        return
      end
    end

    cart_items.each do |item|
      product = item[:product]
      quantity = item[:quantity]
      product.update!(stock: product.stock - quantity)
    end

    session[:cart] = {}
    redirect_to root_path, notice: "Checkout successful! Thank you for your purchase."
  end

  private

  def cart_items
    return [] if session[:cart].blank?
    session[:cart].map do |product_id, quantity|
      product = Product.find(product_id)
      { product: product, quantity: quantity.to_i }
    end
  end
end