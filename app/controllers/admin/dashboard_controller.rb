class Admin::DashboardController < ApplicationController
  before_action :require_authentication
  before_action :require_admin

  def index
    @products_count = Product.count
    @orders_count = Order.count
    @pending_orders = Order.pending.count
    @revenue = Order.paid.sum(:total)
    @recent_orders = Order.includes(:user)
      .order(created_at: :desc)
      .limit(10)
  end

  private

  def require_admin
    redirect_to root_path,
      alert: "You are not authorized." unless Current.user&.admin?
  end
end