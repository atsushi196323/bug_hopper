require 'rails_helper'

RSpec.describe Comment, type: :model do
  describe 'associations' do
    it { should belong_to(:user) }
    it { should belong_to(:issue) }
  end

  describe 'validations' do
    it { should validate_presence_of(:body) }
  end

  describe 'callbacks' do
    it 'sends email notification after creation' do
      comment = build(:comment)

      expect {
        comment.save
      }.to have_enqueued_job(ActionMailer::MailDeliveryJob)
    end
  end
end
