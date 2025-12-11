class CreateQuizSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :quiz_sessions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :quiz, null: false, foreign_key: true
      t.string  :status, null: false, default: "waiting"
      t.integer :score, null: false, default: 0
      t.integer :current_position, null: false, default: 1

      t.timestamps
    end
  end
end
