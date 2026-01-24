# Admin user
admin = User.find_or_create_by!(email_address: "admin@counciltrak.com") do |u|
  u.name = "Admin"
  u.password = "password"
  u.password_confirmation = "password"
  u.role = :admin
end
puts "Created admin user: #{admin.email_address}"

# Test user
test_user = User.find_or_create_by!(email_address: "user@example.com") do |u|
  u.name = "Test User"
  u.password = "password"
  u.password_confirmation = "password"
  u.role = :user
end
puts "Created test user: #{test_user.email_address}"

# Jersey City
jc = Municipality.find_or_create_by!(slug: "jersey-city-nj") do |m|
  m.name = "Jersey City"
  m.state = "NJ"
  m.county = "Hudson"
  m.website = "https://www.jerseycitynj.gov"
  m.population = 292449
  m.government_type = :mayor_council
  m.council_size = 9
  m.ward_count = 6
  m.timezone = "Eastern Time (US & Canada)"
end
puts "Created municipality: #{jc.name}, #{jc.state}"

# Jersey City Council Members
council_members = [
  { first_name: "James", last_name: "Solomon", title: :mayor, seat_type: :at_large, party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Rolando", last_name: "Lavaro", title: :council_president, seat_type: :at_large, party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Denise", last_name: "Ridley", title: :council_member, seat_type: :ward, ward: "A", party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Joel", last_name: "Brooks", title: :council_member, seat_type: :ward, ward: "B", party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Thomas", last_name: "Zuppa, Jr.", title: :council_member, seat_type: :ward, ward: "C", party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Jake", last_name: "Ephros", title: :council_member, seat_type: :ward, ward: "D", party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Eleana", last_name: "Little", title: :council_member, seat_type: :ward, ward: "E", party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Frank", last_name: "Gilmore", title: :council_member, seat_type: :ward, ward: "F", party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Mamta", last_name: "Singh", title: :council_member, seat_type: :at_large, party: :democrat, term_start: Date.new(2026, 1, 15) },
  { first_name: "Michael", last_name: "Griffith", title: :council_member, seat_type: :at_large, party: :democrat, term_start: Date.new(2026, 1, 15) }
]

council_members.each do |attrs|
  member = jc.council_members.find_or_create_by!(first_name: attrs[:first_name], last_name: attrs[:last_name]) do |cm|
    cm.assign_attributes(attrs)
  end
  puts "  Created council member: #{member.full_name} (#{member.title})"
end

# Test user follows Jersey City
MunicipalityFollow.find_or_create_by!(user: test_user, municipality: jc)
puts "Test user now follows #{jc.name}"
