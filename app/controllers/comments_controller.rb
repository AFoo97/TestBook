class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to posts_path, notice: "Comment added!"
    else
      redirect_to posts_path, alert: "Could not add comment."
    end
  end

  def destroy
    @comment = Comment.find(params[:id])
    if @comment.user == current_user
      @comment.destroy
      redirect_to posts_path, notice: "Comment deleted!"
    else
      redirect_to posts_path, alert: "You cannot delete this comment."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
