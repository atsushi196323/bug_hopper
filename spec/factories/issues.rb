FactoryBot.define do
  factory :issue do
    sequence(:title) { |n| "Issue ##{n}" }
    status { :open }
    priority { :medium }
    association :user

    trait :in_progress do
      status { :in_progress }
    end

    trait :done do
      status { :done }
    end

    trait :high_priority do
      priority { :high }
    end
  end
end
