# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
vahan = User.create(username: "Vahan", password: "vahan")
ani = User.create(username: "Ani", password: "ani")

vahan.tasks.create(title: "Be patient", details: "Do not fear! Stand firm and see the salvation of the Lord that he will provide for you today!")
ani.tasks.create(title: "Be happy", details: "Do not worry! Stand firm and see the salvation of the Lord that he will provide for you today!")
