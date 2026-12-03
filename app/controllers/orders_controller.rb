class OrdersController < ApplicationController
  before_action :require_authentication

  def show
    @order = Current.user.orders
      .includes(order_items: :product)
      .find(params[:id])
  end
end