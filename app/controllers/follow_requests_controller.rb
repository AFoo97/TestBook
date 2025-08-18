class FollowRequestsController < ApplicationController
  def create
    @follow_request = current_user.followed_requests.build(followed_id: params[:followed_id])
    if @follow_request.save
      redirect_to users_path, notice: "Follow request sent!"
    else
      redirect_to users_path, alert: "Unable to send request."
    end
  end
end
