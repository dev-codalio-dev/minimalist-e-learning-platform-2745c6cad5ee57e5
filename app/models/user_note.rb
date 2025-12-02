# frozen_string_literal: true

class UserNote < ApplicationRecord
  belongs_to :user
  belongs_to :course_lesson

  validates :content, presence: true

  rhino_owner :course_lesson
  rhino_references [ :user, :course_lesson ]
end
