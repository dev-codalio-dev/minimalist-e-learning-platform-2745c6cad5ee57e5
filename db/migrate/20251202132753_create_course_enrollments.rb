class CreateCourseEnrollments < ActiveRecord::Migration[7.2]
  def change
    create_table :course_enrollments do |t|
      t.integer :progress_percentage, null: false, default: 0
      t.references :user, null: false, foreign_key: true
      t.references :learning_course, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end

    add_index :course_enrollments, [ :user_id, :learning_course_id ], unique: true
  end
end
