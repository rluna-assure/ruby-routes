# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

BlogPost.create!(title: ' test 2', description: 'dessss 1', author: 'ss1')
BlogPost.create!(title: ' test 3', description: 'dessss 2', author: 'ss2')
BlogPost.create!(title: ' test 4', description: 'dessss 3', author: 'ss3')
BlogPost.create!(title: ' test 5', description: 'dessss 4', author: 'ss4')
BlogPost.create!(title: ' test 6', description: 'dessss 5', author: 'ss5')
