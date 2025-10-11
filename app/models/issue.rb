class Issue < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :issue_labels, dependent: :destroy
  has_many :labels, through: :issue_labels
  has_many_attached :images

  enum :status, { open: 0, in_progress: 1, done: 2 }, default: :open
  enum :priority, { low: 0, medium: 1, high: 2 }, default: :medium

  def self.ransackable_attributes(auth_object = nil)
    ["created_at", "id", "priority", "status", "title", "updated_at", "user_id"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["labels", "user", "comments", "issue_labels"]
  end
end
