class CreateUserNotes < ActiveRecord::Migration[7.2]
  def change
    create_table :user_notes do |t|
      t.text :content, null: false
      t.integer :video_timestamp
      t.references :user, null: false, foreign_key: true
      t.references :course_lesson, null: false, foreign_key: true

      t.timestamps
    end
  end
end
