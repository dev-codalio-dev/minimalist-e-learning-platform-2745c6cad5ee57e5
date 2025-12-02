# frozen_string_literal: true

class CourseLesson < ApplicationRecord
  belongs_to :learning_course

  has_many :lesson_completions, dependent: :destroy
  has_many :user_notes, dependent: :destroy
  has_one_attached :video_content

  validates :title, presence: true
  validates :position, presence: true, numericality: { only_integer: true, greater_than: 0 }

  rhino_owner :learning_course
  rhino_references [ :learning_course ]
end
