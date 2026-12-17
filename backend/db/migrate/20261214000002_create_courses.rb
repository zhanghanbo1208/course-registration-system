class CreateCourses < ActiveRecord::Migration[7.2]
  def change
    create_table :courses do |t|
      t.string :title, null: false
      t.string :code, null: false

      t.timestamps
    end
    add_index :courses, :code, unique: true
  end
end