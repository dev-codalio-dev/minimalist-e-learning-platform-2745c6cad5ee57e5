# frozen_string_literal: true

FactoryBot.define do
  factory :course_lesson do
    title { "MyString" }
    description { "MyText" }
    position { 1 }
    learning_course { nil }
  end
end
