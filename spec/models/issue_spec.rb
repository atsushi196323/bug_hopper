require 'rails_helper'

RSpec.describe Issue, type: :model do
  describe 'associations' do
    it { should belong_to(:user) }
    it { should have_many(:comments).dependent(:destroy) }
    it { should have_many(:issue_labels).dependent(:destroy) }
    it { should have_many(:labels).through(:issue_labels) }
  end

  describe 'enums' do
    it { should define_enum_for(:status).with_values(open: 0, in_progress: 1, done: 2) }
    it { should define_enum_for(:priority).with_values(low: 0, medium: 1, high: 2) }
  end

  describe 'default values' do
    it 'has default status as open' do
      issue = create(:issue)
      expect(issue.status).to eq('open')
    end

    it 'has default priority as medium' do
      issue = create(:issue)
      expect(issue.priority).to eq('medium')
    end
  end

  describe 'ransackable attributes' do
    it 'allows ransack on specific attributes' do
      expect(Issue.ransackable_attributes).to include('title', 'status', 'priority')
    end
  end
end
