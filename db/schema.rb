# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_15_141631) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "books", force: :cascade do |t|
    t.string "author"
    t.string "cover_image_url"
    t.datetime "created_at", null: false
    t.text "recommendation_tags"
    t.integer "target_grade_max"
    t.integer "target_grade_min"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "exams", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "status"
    t.integer "target_grade"
    t.integer "time_limit"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "parent_children", force: :cascade do |t|
    t.bigint "child_id", null: false
    t.datetime "created_at", null: false
    t.bigint "parent_id", null: false
    t.datetime "updated_at", null: false
    t.index ["child_id"], name: "index_parent_children_on_child_id"
    t.index ["parent_id", "child_id"], name: "index_parent_children_on_parent_id_and_child_id", unique: true
    t.index ["parent_id"], name: "index_parent_children_on_parent_id"
  end

  create_table "questions", force: :cascade do |t|
    t.string "category"
    t.text "content_html"
    t.integer "correct_answer"
    t.datetime "created_at", null: false
    t.integer "difficulty"
    t.bigint "exam_id", null: false
    t.jsonb "options"
    t.integer "score"
    t.datetime "updated_at", null: false
    t.index ["exam_id"], name: "index_questions_on_exam_id"
  end

  create_table "submissions", force: :cascade do |t|
    t.jsonb "answers"
    t.datetime "created_at", null: false
    t.bigint "exam_id", null: false
    t.jsonb "result_analysis"
    t.datetime "started_at"
    t.datetime "submitted_at"
    t.integer "total_score"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["exam_id"], name: "index_submissions_on_exam_id"
    t.index ["user_id"], name: "index_submissions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.integer "class_number"
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.integer "grade"
    t.string "name", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role", default: 0, null: false
    t.string "school_name"
    t.string "student_code"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["student_code"], name: "index_users_on_student_code", unique: true
  end

  add_foreign_key "parent_children", "users", column: "child_id"
  add_foreign_key "parent_children", "users", column: "parent_id"
  add_foreign_key "questions", "exams"
  add_foreign_key "submissions", "exams"
  add_foreign_key "submissions", "users"
end
