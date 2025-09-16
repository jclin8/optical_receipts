# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Creating customer..."
3.times do
  Customer.find_or_create_by(name: Faker::Name.name) do |customer|
    customer.ic_number = Faker::Number.number(digits: 12)
    customer.reference_no = "RN-#{Faker::Number.number(digits: 5)}"
    customer.phone = Faker::PhoneNumber.cell_phone
    customer.date_of_birth = Faker::Date.birthday(min_age: 18, max_age: 80)
  end
end

puts "Creating prescription..."
Prescription.find_or_create_by(customer: Customer.first) do |prescription|
  prescription.rx_number = "RX-3459209",
  prescription.pg_number = "26393",
  prescription.so_number = "SO-001",
  prescription.dominant_eye = :left,
  prescription.subjective_rx = {
    "R" => {"SPH" => -1.00, "DVA" => "6/7.5"},
    "L" => {"SPH" => -1.50, "DVA" => "6/7.5"}
  }
end