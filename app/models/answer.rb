class Answer < ApplicationRecord
  belongs_to :quiz_session
  belongs_to :question

  # Rails 8: must specify a coder explicitly
  # Store the array as JSON in the text column
  serialize :selected_option_ids, type: Array, coder: JSON

  validates :correct, inclusion: { in: [true, false] }
end
