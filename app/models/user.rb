class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  has_many :followed_requests, foreign_key: :follower_id, class_name: "FollowRequest", dependent: :destroy
  has_many :followers_requests, foreign_key: :followed_id, class_name: "FollowRequest", dependent: :destroy

  has_many :following, through: :followed_requests, source: :followed, -> { where(follow_requests: { status: 'accepted' }) }
  has_many :followers, through: :followers_requests, source: :follower, -> { where(follow_requests: { status: 'accepted' }) }

  has_one_attached :profile_picture

  after_create :send_welcome_email

  private

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_later
  end
end
