ActiveRecord::Schema[7.2].define(version: 2026_12_14_000003) do
  create_table "courses", force: :cascade do |t|
    t.string "title", null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end
  add_index "courses", ["code"], name: "index_courses_on_code", unique: true

  create_table "enrolments", force: :cascade do |t|
    t.bigint "student_id", null: false
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end
  add_index "enrolments", ["course_id"], name: "index_enrolments_on_course_id"
  add_index "enrolments", ["student_id", "course_id"], name: "index_enrolments_on_student_id_and_course_id", unique: true
  add_foreign_key "enrolments", "courses", on_delete: :cascade
  add_foreign_key "enrolments", "students", on_delete: :cascade

  create_table "students", force: :cascade do |t|
    t.string "name", null: false
    t.string "student_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end
  add_index "students", ["student_id"], name: "index_students_on_student_id", unique: true
end