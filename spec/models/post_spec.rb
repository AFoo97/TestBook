require 'rails_helper'

RSpec.describe "Posts", type: :feature do
  it "shows posts index" do
    user = User.create(email: "test@example.com", password: "password")
    login_as(user, scope: :user)
    visit posts_path
    expect(page).to have_content("Posts")
  end
end
