require 'faker'

# 按顺序清理数据
Categorization.destroy_all
Product.destroy_all
Category.destroy_all

# 创建类别
categories = [
  Category.create!(name: "Smartphones"),
  Category.create!(name: "Laptops"),
  Category.create!(name: "Audio"),
  Category.create!(name: "Gaming"),
  Category.create!(name: "Wearables"),
  Category.create!(name: "Tablets"),
  Category.create!(name: "Cameras"),
  Category.create!(name: "Smart Home")
]

# 品牌和类型
brands = %w[Apple Samsung Sony Microsoft Bose Nintendo Canon Amazon Google]
types = %w[Smartphone Laptop Headphones Console Watch Tablet Camera Speaker]

# 生成 20 个产品并分配类别
20.times do
  product = Product.create!(
    name: "#{brands.sample} #{types.sample} #{Faker::Number.between(from: 5, to: 15)}",
    description: "A #{Faker::Hacker.adjective} electronic device from #{brands.sample}. #{Faker::Lorem.sentence}",
    price: Faker::Commerce.price(range: 29.99..2499.99),
    stock: Faker::Number.between(from: 10, to: 100)
  )
  product.categories << categories.sample
end

puts "Seeded 20 products and #{categories.size} categories."
