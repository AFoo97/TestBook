10.times do |i|
  User.create!(
    email: "user#{i}@example.com",
    password: "password"
  )
end

User.all.each do |user|
  3.times { user.posts.create!(content: Faker::Lorem.sentence) }
end
