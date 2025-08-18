require 'rails_helper'

RSpec.describe User, type: :model do
  it "can create posts" do
    user = User.create(email: "test@example.com", password: "password")
    post = user.posts.create(content: "Hello World")
    expect(user.posts.first).to eq(post)
  end
end

