# frozen_string_literal: true

FactoryBot.define do
  factory :user_note do
    content { "MyText" }
    video_timestamp { 1 }
    user { nil }
    course_lesson { nil }
  end
end
