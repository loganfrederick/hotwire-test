# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create sample tasks for the Hotwire demo
Task.create!([
  { title: "Learn Hotwire basics", completed: true },
  { title: "Build a task manager with Turbo", completed: true },
  { title: "Add Stimulus controllers for interactivity", completed: false },
  { title: "Style the app with Tailwind CSS", completed: false },
  { title: "Deploy the application", completed: false }
])

puts "Created #{Task.count} sample tasks!"
