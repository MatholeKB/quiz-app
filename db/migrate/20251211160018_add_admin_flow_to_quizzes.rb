class AddAdminFlowToQuizzes < ActiveRecord::Migration[8.1]
  def change
    add_column :quizzes, :admin_controls_flow, :boolean, null: false, default: false
    add_column :quizzes, :current_position, :integer, null: false, default: 1
  end
end
