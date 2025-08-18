class PostsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Get posts from current user + users they follow (accepted)
    @posts = Post.where(user: current_user.accepted_following)
                 .or(Post.where(user: current_user))
                 .order(created_at: :desc)
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to posts_path, notice: "Post created successfully!"
    else
      render :new
    end
  end

  def destroy
    @post = Post.find_by(id: params[:id])
    if @post.nil?
      redirect_to posts_path, alert: "Post not found."
      return
    end

    if @post.user == current_user
      @post.destroy
      redirect_to posts_path, notice: "Post deleted!"
    else
      redirect_to posts_path, alert: "You can only delete your own posts."
    end
  end

  private

  def post_params
    params.require(:post).permit(:content, :image)
  end

  def set_post
    @post = Post.find(params[:id])
  end

end
