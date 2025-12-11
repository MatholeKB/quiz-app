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

ActiveRecord::Schema[8.1].define(version: 2025_12_11_200657) do
  create_table "answers", force: :cascade do |t|
    t.boolean "correct", default: false
    t.datetime "created_at", null: false
    t.integer "points", default: 0
    t.integer "question_id", null: false
    t.integer "quiz_session_id", null: false
    t.text "selected_option_ids"
    t.text "typed_response"
    t.datetime "updated_at", null: false
    t.index ["question_id"], name: "index_answers_on_question_id"
    t.index ["quiz_session_id"], name: "index_answers_on_quiz_session_id"
  end

  create_table "options", force: :cascade do |t|
    t.boolean "correct", default: false, null: false
    t.datetime "created_at", null: false
    t.integer "question_id", null: false
    t.string "text", null: false
    t.datetime "updated_at", null: false
    t.index ["question_id"], name: "index_options_on_question_id"
  end

  create_table "questions", force: :cascade do |t|
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.integer "position"
    t.string "question_type", default: "multiple_choice", null: false
    t.integer "quiz_id", null: false
    t.integer "time_limit"
    t.datetime "updated_at", null: false
    t.index ["quiz_id"], name: "index_questions_on_quiz_id"
  end

  create_table "quiz_sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "current_position", default: 1, null: false
    t.integer "quiz_id", null: false
    t.integer "score", default: 0, null: false
    t.string "status", default: "waiting", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["quiz_id"], name: "index_quiz_sessions_on_quiz_id"
    t.index ["user_id"], name: "index_quiz_sessions_on_user_id"
  end

  create_table "quizzes", force: :cascade do |t|
    t.boolean "admin_controls_flow", default: false, null: false
    t.datetime "created_at", null: false
    t.integer "current_position", default: 1, null: false
    t.text "description"
    t.integer "question_time_limit"
    t.string "status", default: "draft", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.boolean "first_login", default: true, null: false
    t.datetime "invited_at"
    t.string "name", null: false
    t.string "password_digest", null: false
    t.string "role", default: "player", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "answers", "questions"
  add_foreign_key "answers", "quiz_sessions"
  add_foreign_key "options", "questions"
  add_foreign_key "questions", "quizzes"
  add_foreign_key "quiz_sessions", "quizzes"
  add_foreign_key "quiz_sessions", "users"
end
