class FollowRequest < ApplicationRecord
  enum status: { pending: 0, accepted: 1, rejected: 2 }

  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"
end
