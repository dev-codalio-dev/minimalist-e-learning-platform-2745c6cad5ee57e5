# frozen_string_literal: true

FactoryBot.define do
  factory :learning_course do
    title { "MyString" }
    description { "MyText" }
    instructor { nil }
    organization { nil }
  end
end
