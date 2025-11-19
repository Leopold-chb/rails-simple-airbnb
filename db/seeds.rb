# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Supprimer les anciens appartements et réservations pour éviter les doublons
Reservation.destroy_all
Flat.destroy_all

Flat.create!(
  name: 'Light & Spacious Garden Flat London',
  address: '10 Clifton Gardens London W9 1DT',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful conservatory. Perfect for a family getaway in the heart of London.',
  price_per_night: 75,
  number_of_guests: 3,
  picture_url: 'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=1200&q=80'
)

Flat.create!(
  name: 'Stylish House Close to River Thames',
  address: '5 Queensmill Road London SW6 6JP',
  description: 'Lovely warm comfortable and stylishly furnished house. Private bedroom and bathroom with shared living areas. Enjoy stunning views of the Thames and easy access to Chelsea.',
  price_per_night: 65,
  number_of_guests: 2,
  picture_url: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=1200&q=80'
)

Flat.create!(
  name: 'St Pancras Clock Tower Guest Suite',
  address: 'Euston Rd London N1C 4QP',
  description: 'A mini apartment within the clock tower apartment at St Pancras Station, with its own en suite bathroom and kitchen and sitting area. Unique experience in a historic building.',
  price_per_night: 110,
  number_of_guests: 2,
  picture_url: 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=1200&q=80'
)

Flat.create!(
  name: 'Beautiful Flat in Central London',
  address: '15 Kensington High Street London W8 5NP',
  description: 'Beautiful flat in the heart of London. Perfect for exploring the city. Close to museums, parks, and restaurants. Modern amenities with classic British charm.',
  price_per_night: 95,
  number_of_guests: 4,
  picture_url: 'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=1200&q=80'
)

Flat.create!(
  name: 'Modern Loft in Shoreditch',
  address: '23 Brick Lane London E1 6SB',
  description: 'Stylish converted warehouse loft with exposed brick walls and high ceilings. Located in the trendy Shoreditch area, surrounded by cafes, galleries, and nightlife.',
  price_per_night: 120,
  number_of_guests: 2,
  picture_url: 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=1200&q=80'
)

Flat.create!(
  name: 'Cozy Victorian House in Notting Hill',
  address: '42 Portobello Road London W11 3DB',
  description: 'Charming Victorian house with period features. Located on the famous Portobello Road, perfect for antique shopping and exploring Notting Hill. Beautiful garden included.',
  price_per_night: 130,
  number_of_guests: 5,
  picture_url: 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1200&q=80'
)

Flat.create!(
  name: 'Luxury Penthouse with City Views',
  address: '88 Canary Wharf London E14 5AB',
  description: 'Stunning penthouse apartment with panoramic views of London. Modern design, fully equipped kitchen, and access to building amenities including gym and concierge.',
  price_per_night: 250,
  number_of_guests: 4,
  picture_url: 'https://images.unsplash.com/photo-1512918728675-ed5a9ecdebfd?w=1200&q=80'
)

Flat.create!(
  name: 'Riverside Apartment in Greenwich',
  address: '12 Thames Street London SE10 9ER',
  description: 'Beautiful riverside apartment with views of the Thames and Greenwich Park. Close to the Cutty Sark and Royal Observatory. Perfect for a peaceful stay.',
  price_per_night: 85,
  number_of_guests: 3,
  picture_url: 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=1200&q=80'
)

Flat.create!(
  name: 'Charming Studio in Covent Garden',
  address: '7 Floral Street London WC2E 9DJ',
  description: 'Cozy studio apartment in the heart of Covent Garden. Perfect for solo travelers or couples. Walking distance to theaters, restaurants, and shopping.',
  price_per_night: 70,
  number_of_guests: 2,
  picture_url: 'https://images.unsplash.com/photo-1505843513577-22bb7d21e455?w=1200&q=80'
)

Flat.create!(
  name: 'Family-Friendly House in Hampstead',
  address: '18 Heath Street London NW3 6TE',
  description: 'Spacious family house near Hampstead Heath. Large garden, multiple bedrooms, and fully equipped kitchen. Perfect for families wanting to explore North London.',
  price_per_night: 180,
  number_of_guests: 6,
  picture_url: 'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=1200&q=80'
)

# Créer quelques réservations de test
puts "Création de réservations de test..."

flat1 = Flat.first
flat2 = Flat.second

if flat1 && flat2
  # Réservation passée
  Reservation.create!(
    flat: flat1,
    start_date: Date.today - 10,
    end_date: Date.today - 7,
    number_of_guests: 2,
    guest_name: 'Marie Dupont',
    guest_email: 'marie.dupont@example.com',
    status: 'confirmed'
  )

  # Réservation en cours
  Reservation.create!(
    flat: flat1,
    start_date: Date.today - 2,
    end_date: Date.today + 3,
    number_of_guests: 3,
    guest_name: 'Jean Martin',
    guest_email: 'jean.martin@example.com',
    status: 'confirmed'
  )

  # Réservation à venir
  Reservation.create!(
    flat: flat1,
    start_date: Date.today + 7,
    end_date: Date.today + 10,
    number_of_guests: 2,
    guest_name: 'Sophie Bernard',
    guest_email: 'sophie.bernard@example.com',
    status: 'confirmed'
  )

  # Réservation à venir pour un autre appartement
  Reservation.create!(
    flat: flat2,
    start_date: Date.today + 5,
    end_date: Date.today + 8,
    number_of_guests: 2,
    guest_name: 'Pierre Leroy',
    guest_email: 'pierre.leroy@example.com',
    status: 'confirmed'
  )

  puts "✅ #{Reservation.count} réservations créées avec succès !"
end
