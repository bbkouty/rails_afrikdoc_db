# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Nettoyage de la base..."
Appointment.destroy_all
Doctor.destroy_all
Patient.destroy_all

puts "Création des docteurs..."
10.times do
  Doctor.create!(
    first_name: Faker::Name.first_name,
    last_name:  Faker::Name.last_name,
    specialty:  ["Cardiologie", "Dermatologie", "Pédiatrie", "Chirurgie"].sample,
    zip_code:   rand(10000..99999).to_s
  )
end

puts "Création des patients..."
30.times do
  Patient.create!(
    first_name: Faker::Name.first_name,
    last_name:  Faker::Name.last_name
  )
end

puts "Création des rendez-vous..."
100.times do
  Appointment.create!(
    date:    Faker::Time.forward(days: 30, period: :day),
    doctor:  Doctor.all.sample,
    patient: Patient.all.sample
  )
end

puts "Seeds terminés ✅"
