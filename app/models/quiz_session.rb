class QuizSession < ApplicationRecord
  belongs_to :user
  belongs_to :quiz
  has_many   :answers, dependent: :destroy

  enum :status, {
    waiting:     "waiting",
    in_progress: "in_progress",
    completed:   "completed"
  }

  def current_question
    quiz.questions.order(:position)[current_position - 1]
  end

  def finished?
    current_position > quiz.questions.count
  end
end
