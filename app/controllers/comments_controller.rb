class CommentsController < ApplicationController
  before_action :set_post

  def create
    @comment = @post.comments.new(params.expect(comment: [ :content ]))
    @comment.save
    redirect_to @post, notice: "comment was successfully created."
  end

  def destroy
    @comment = @post.comments.find(params[:id])
    @comment.destroy
    redirect_to @post, notice: "Comment was successfully destroyed."
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end
end
