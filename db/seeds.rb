# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Seeding Currency..."

Currency.find_or_create_by!(code: "EUR")
Currency.find_or_create_by!(code: "USD")
Currency.find_or_create_by!(code: "GBP")

puts "Seeding Departments..."

Department.find_or_create_by!(name: "IT")
Department.find_or_create_by!(name: "HR")
Department.find_or_create_by!(name: "Finance")
Department.find_or_create_by!(name: "Procurement")