class CheckoutController < ApplicationController
  before_action :require_authentication

  def new
    @cart_items = cart_products
    @total = calculate_total
  end

  def create
    cart = session[:cart] || {}

    if cart.empty?
      redirect_to cart_path,
        alert: "Your cart is empty."
      return
    end

    products = Product.published
      .where(id: cart.keys)
      .index_by { |product| product.id.to_s }

    order = nil

    Order.transaction do
      order = Current.user.orders.create!(
        status: :pending,
        email: params[:email],
        phone: params[:phone],
        address: params[:address],
        total: 0
      )

      cart.each do |product_id, quantity|
        product = products[product_id]
        raise ActiveRecord::Rollback unless product

        quantity = Integer(quantity)

        product.lock!

        raise ActiveRecord::Rollback if quantity <= 0
        raise ActiveRecord::Rollback if product.stock < quantity

        order.order_items.create!(
          product: product,
          quantity: quantity,
          unit_price: product.price
        )

        product.update!(
          stock: product.stock - quantity
        )
      end

      order.update!(total: order.calculate_total)
    end

    if order&.persisted?
      session[:cart] = {}
      redirect_to order_path(order),
        notice: "Your order has been created."
    else
      redirect_to cart_path,
        alert: "Unable to process your order. Please check stock."
    end

  rescue ArgumentError, ActiveRecord::RecordInvalid,
         ActiveRecord::RecordNotFound
    redirect_to cart_path,
      alert: "Please check your order details and try again."
  end

  private

  def cart_products
    cart = session[:cart] || {}

    Product.published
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