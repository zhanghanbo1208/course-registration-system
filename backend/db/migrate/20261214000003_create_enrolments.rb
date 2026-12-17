class CreateEnrolments < ActiveRecord::Migration[7.2]
  def change
    create_table :enrolments do |t|
      t.references :student, null: false, foreign_key: { on_delete: :cascade }
      t.references :course, null: false, foreign_key: { on_delete: :cascade }

      t.timestamps
    end
    add_index :enrolments, [:student_id, :course_id], unique: true
  end
end