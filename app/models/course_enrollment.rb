# frozen_string_literal: true

class CourseEnrollment < ApplicationRecord
  belongs_to :user
  belongs_to :learning_course
  belongs_to :organization

  validates :progress_percentage, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  rhino_owner :organization
  rhino_references [ :user, :learning_course, :organization ]
end
