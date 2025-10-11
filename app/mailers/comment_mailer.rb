class CommentMailer < ApplicationMailer
  def created(comment_id)
    @comment = Comment.find(comment_id)
    @issue = @comment.issue
    @commenter = @comment.user
    @issue_creator = @issue.user

    mail(
      to: @issue_creator.email,
      subject: "New comment on your issue: #{@issue.title}"
    )
  end
end
