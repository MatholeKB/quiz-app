class CreateAnswers < ActiveRecord::Migration[8.1]
  def change
    create_table :answers do |t|
      t.references :quiz_session, null: false, foreign_key: true
      t.references :question, null: false, foreign_key: true

      t.text    :selected_option_ids   # for MCQ/multi-select (store array)
      t.text    :typed_response
      t.boolean :correct, default: false
      t.integer :points,  default: 0

      t.timestamps
    end
  end
end
