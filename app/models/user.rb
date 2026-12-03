class User < ApplicationRecord
  has_many :orders, dependent: :destroy

  enum :role, {
    customer: "customer",
    admin: "admin"
  }, default: :customer

  def admin?
    role == "admin"
  end
end