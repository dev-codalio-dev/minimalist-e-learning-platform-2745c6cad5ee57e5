# frozen_string_literal: true

FactoryBot.define do
  factory :lesson_completion do
    completed_at { "2025-12-02 13:28:06" }
    user { nil }
    course_lesson { nil }
  end
end
