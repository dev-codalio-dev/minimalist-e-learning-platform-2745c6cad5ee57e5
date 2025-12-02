class CreateCourseLessons < ActiveRecord::Migration[7.2]
  def change
    create_table :course_lessons do |t|
      t.string :title, null: false
      t.text :description
      t.integer :position, null: false
      t.references :learning_course, null: false, foreign_key: true

      t.timestamps
    end
  end
end
