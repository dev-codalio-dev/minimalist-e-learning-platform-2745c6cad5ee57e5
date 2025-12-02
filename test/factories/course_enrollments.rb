# frozen_string_literal: true

FactoryBot.define do
  factory :course_enrollment do
    progress_percentage { 1 }
    user { nil }
    learning_course { nil }
    organization { nil }
  end
end
