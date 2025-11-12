# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# 1. Clean the database 🗑️
puts "Cleaning database..."
Flat.destroy_all

# 2. Create the instances 🏗️
Flat.create!(
  name: 'Light & Spacious Garden Flat London',
  address: '10 Clifton Gardens London W9 1DT',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful conservatory',
  price_per_night: 75,
  number_of_guests: 3
)

Flat.create!(
  name: 'Sunshine Homestay',
  address: 'Padang Linjong',
  description: "A lovely Balinese home",
  number_of_guests: 9,
)

Flat.create!(
  name: 'Four Season Hotel Bali',
  address: 'In your dreams',
  description: 'Your next white lotus experience',
  price_per_night: 1000000,
  number_of_guests: 1,
)

# 3. Display a message 🎉
puts "Finished! Created #{Flat.count} flats."
