class Product < ApplicationRecord
  belongs_to :category, optional: true

  has_many :order_items, dependent: :restrict_with_error

  has_one_attached :image

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :stock, numericality: {
    only_integer: true,
    greater_than_or_equal_to: 0
  }

  before_validation :generate_slug

  scope :published, -> { where(published: true) }
  scope :featured, -> { published.where(featured: true) }

  private

  def generate_slug
    self.slug = name.parameterize if slug.blank? && name.present?
  end
end