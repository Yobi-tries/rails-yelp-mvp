# 1. Nettoyer la base 🗑️
puts "Cleaning database..."
Restaurant.destroy_all

# 2. Créer les restaurants 🏗️
puts "Creating restaurants..."

restaurants = [
  { name: "Epicure", address: "112 Rue du Faubourg Saint-Honoré, 75008 Paris", phone_number: "0153434200", category: "french" },
  { name: "Dishoom", address: "7 Boundary St, London E2 7JE", phone_number: "02074201700", category: "japanese" },
  { name: "Pizza East", address: "56A Shoreditch High St, London E1 6PQ", phone_number: "02077291888", category: "italian" },
  { name: "Golden Dragon", address: "28-29 Gerrard St, London W1D 6JW", phone_number: "02077342763", category: "chinese" },
  { name: "Belga Queen", address: "Rue du Fossé aux Loups 32, 1000 Bruxelles", phone_number: "022178727", category: "belgian" }
]

restaurants.each do |attributes|
  Restaurant.create!(attributes)
  puts "Created #{attributes[:name]}"
end

puts "Creating reviews..."

Restaurant.all.each do |restaurant|
  rand(2..5).times do
    restaurant.reviews.create!(
      content: Faker::Restaurant.review,
      rating: rand(0..5)
    )
  end
end

puts "Finished! Created #{Review.count} reviews."

# 3. Message final
puts "Finished! Created #{Restaurant.count} restaurants."
