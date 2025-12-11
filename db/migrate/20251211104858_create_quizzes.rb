class CreateQuizzes < ActiveRecord::Migration[8.1]
  def change
    create_table :quizzes do |t|
      t.string  :title,       null: false
      t.text    :description
      t.string  :status,      null: false, default: "draft"
      t.integer :question_time_limit  # default per-question timer, optional

      t.timestamps
    end
  end
end
