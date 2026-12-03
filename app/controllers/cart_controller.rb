class CartController < ApplicationController
  def show
    @cart_items = cart_products
    @total = calculate_total
  end

  def add
    product = Product.published.find(params[:product_id])

    cart = session[:cart] || {}
    key = product.id.to_s

    current_quantity = cart.fetch(key, 0).to_i

    if current_quantity < product.stock
      cart[key] = current_quantity + 1
      session[:cart] = cart
      flash[:notice] = "Product added to cart."
    else
      flash[:alert] = "Not enough stock available."
    end

    redirect_back fallback_location: products_path
  end

  def update
    product = Product.published.find(params[:product_id])
    quantity = params[:quantity].to_i

    cart = session[:cart] || {}

    if quantity <= 0
      cart.delete(product.id.to_s)
    elsif quantity <= product.stock
      cart[product.id.to_s] = quantity
    else
      flash[:alert] = "Requested quantity exceeds stock."
    end

    session[:cart] = cart
    redirect_to cart_path
  end

  def remove
    cart = session[:cart] || {}
    cart.delete(params[:product_id].to_s)

    session[:cart] = cart

    redirect_to cart_path
  end

  private

  def cart_products
    cart = session[:cart] || {}

    Product.published
      .with_attached_image
      .where(id: cart.keys)
      .map do |product|
        {
          product: product,
          quantity: cart[product.id.to_s].to_i
        }
      end
  end

  def calculate_total
    cart_products.sum do |item|
      item[:product].price * item[:quantity]
    end
  end
end