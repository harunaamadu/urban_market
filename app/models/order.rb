class Order < ApplicationRecord
  belongs_to :user

  has_many :order_items, dependent: :destroy

  enum :status, {
    pending: "pending",
    paid: "paid",
    processing: "processing",
    shipped: "shipped",
    delivered: "delivered",
    cancelled: "cancelled"
  }, default: :pending

  validates :email, :phone, :address, presence: true

  def calculate_total
    order_items.sum do |item|
      item.quantity * item.unit_price
    end
  end
end