# frozen_string_literal: true

class LearningCourse < ApplicationRecord
  belongs_to :instructor, class_name: "User"
  belongs_to :organization

  has_many :course_lessons, dependent: :destroy
  has_many :course_enrollments, dependent: :destroy

  validates :title, presence: true

  rhino_owner :organization
  rhino_references [ :instructor, :organization ]
end
