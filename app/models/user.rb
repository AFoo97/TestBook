class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  has_many :followed_requests,
           foreign_key: :follower_id,
           class_name: "FollowRequest",
           dependent: :destroy

  has_many :followers_requests,
           foreign_key: :followed_id,
           class_name: "FollowRequest",
           dependent: :destroy

  # Corrected self-referential associations with scope
  has_many :following,
           -> { where(follow_requests: { status: 'accepted' }) },
           through: :followed_requests,
           source: :followed

  has_many :followers,
           -> { where(follow_requests: { status: 'accepted' }) },
           through: :followers_requests,
           source: :follower

  has_one_attached :profile_picture

  # Welcome email
  after_create :send_welcome_email

  private

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_later
  end
end

