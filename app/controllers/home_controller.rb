class HomeController < ApplicationController
  def index
    @featured_products = Product.featured
      .includes(:category)
      .with_attached_image
      .limit(8)

    @categories = Category.all
  end
end