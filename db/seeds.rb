categories = [
  "Clothing",
  "Footwear",
  "Accessories",
  "Electronics"
]

categories.each do |name|
  Category.find_or_create_by!(slug: name.parameterize) do |category|
    category.name = name
  end
end

products = [
  {
    name: "Classic White Sneakers",
    price: 450,
    stock: 20,
    category: "Footwear",
    featured: true
  },
  {
    name: "Premium Black T-Shirt",
    price: 180,
    stock: 30,
    category: "Clothing",
    featured: true
  },
  {
    name: "Leather Crossbody Bag",
    price: 350,
    stock: 15,
    category: "Accessories",
    featured: true
  },
  {
    name: "Wireless Headphones",
    price: 650,
    stock: 12,
    category: "Electronics",
    featured: true
  }
]

products.each do |attributes|
  category = Category.find_by!(
    slug: attributes[:category].parameterize
  )

  Product.find_or_create_by!(
    slug: attributes[:name].parameterize
  ) do |product|
    product.name = attributes[:name]
    product.price = attributes[:price]
    product.stock = attributes[:stock]
    product.category = category
    product.featured = attributes[:featured]
    product.published = true
    product.description = "Discover quality and style with this carefully selected product."
  end
end