class CreateLessonCompletions < ActiveRecord::Migration[7.2]
  def change
    create_table :lesson_completions do |t|
      t.datetime :completed_at, null: false
      t.references :user, null: false, foreign_key: true
      t.references :course_lesson, null: false, foreign_key: true

      t.timestamps
    end

    add_index :lesson_completions, [ :user_id, :course_lesson_id ], unique: true
  end
end
