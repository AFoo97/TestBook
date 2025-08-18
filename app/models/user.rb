class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  # Follow requests
  has_many :followed_requests,
           foreign_key: :follower_id,
           class_name: "FollowRequest",
           dependent: :destroy

  has_many :followers_requests,
           foreign_key: :followed_id,
           class_name: "FollowRequest",
           dependent: :destroy

  # Following and followers associations (without lambda)
  has_many :following, through: :followed_requests, source: :followed
  has_many :followers, through: :followers_requests, source: :follower

  has_one_attached :profile_picture

  # Welcome email after signup
  after_create :send_welcome_email

  # Helper methods to get only accepted follows
  def accepted_following
    following.merge(FollowRequest.where(status: 1))
  end

  def accepted_followers
    followers.merge(FollowRequest.where(status: 1))
  end

  private

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_later
  end
end


