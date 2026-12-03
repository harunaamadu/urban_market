class ProductsController < ApplicationController
  def index
    @products = Product.published
      .includes(:category)
      .with_attached_image
      .order(created_at: :desc)

    if params[:category].present?
      @products = @products.joins(:category)
        .where(categories: { slug: params[:category] })
    end

    if params[:q].present?
      @products = @products.where(
        "products.name ILIKE ?",
        "%#{Product.sanitize_sql_like(params[:q])}%"
      )
    end
  end

  def show
    @product = Product.published
      .with_attached_image
      .find_by!(slug: params[:id])
  end
end