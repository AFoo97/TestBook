class FollowRequest < ApplicationRecord
  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"

  # optional: scope for accepted requests
  scope :accepted, -> { where(status: 1) }  # 1 = accepted
end

