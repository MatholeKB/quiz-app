class CreateQuestions < ActiveRecord::Migration[8.1]
  def change
    create_table :questions do |t|
      t.references :quiz, null: false, foreign_key: true
      t.text    :content,       null: false
      t.string  :question_type, null: false, default: "multiple_choice"
      t.integer :time_limit     # per-question override, optional
      t.integer :position       # for ordering questions

      t.timestamps
    end
  end
end
