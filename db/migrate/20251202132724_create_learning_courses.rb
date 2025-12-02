class CreateLearningCourses < ActiveRecord::Migration[7.2]
  def change
    create_table :learning_courses do |t|
      t.string :title, null: false
      t.text :description
      t.references :instructor, null: false, foreign_key: { to_table: :users }
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
