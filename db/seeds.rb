admin = User.find_or_create_by!(email: "admin@demo.com") do |user|
  user.password = "password123"
  user.password_confirmation = "password123"
  user.role = :admin
end

customer = User.find_or_create_by!(email: "customer@demo.com") do |user|
  user.password = "password123"
  user.password_confirmation = "password123"
  user.role = :customer
end

categories = ["Men's Wear", "Women's Wear", "Others", "Electronics", "Home", "Books"].map do |name|
  Category.find_or_create_by!(slug: name.parameterize) do |category|
    category.name = name
  end
end

products_data = [
  ["Denim Jacket", "Classic blue denim jacket", 79.5, 50, categories[0]],
  ["Cotton T-Shirt", "Soft daily wear t-shirt", 19.99, 100, categories[0]],
  ["Silk Kurti", "Lightweight festive kurti", 39.99, 65, categories[1]],
  ["Handbag", "Daily use tote handbag", 49.99, 40, categories[1]],
  ["Wireless Headphones", "Noise-cancelling over-ear headphones", 129.99, 30, categories[3]],
  ["Smart Watch", "Fitness tracking smartwatch", 199.0, 20, categories[3]],
  ["Coffee Maker", "12-cup programmable coffee machine", 59.0, 25, categories[4]],
  ["Business Strategy", "Modern strategy guide", 24.99, 35, categories[5]]
]

products_data.each do |title, description, price, stock, category|
  Product.find_or_create_by!(slug: title.parameterize) do |product|
    product.title = title
    product.description = description
    product.price = price
    product.stock = stock
    product.category = category
  end
end

Address.find_or_create_by!(user: customer, line1: "123 Demo Street") do |address|
  address.city = "Austin"
  address.state = "TX"
  address.pincode = "78701"
  address.country = "USA"
end

puts "Seeded demo users:"
puts "Admin: admin@demo.com / password123"
puts "Customer: customer@demo.com / password123"
