class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :issue

  validates :body, presence: true

  after_commit -> { CommentMailer.created(id).deliver_later }, on: :create
end
