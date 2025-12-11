class Quiz < ApplicationRecord
  has_many :quiz_sessions, dependent: :destroy
  has_many :questions, -> { order(:position) }, dependent: :destroy

  enum :status, {
    draft:    "draft",
    lobby:    "lobby",
    live:     "live",
    finished: "finished"
  }

  validates :title, presence: true

  # Leaderboard
  def leaderboard
    quiz_sessions
      .includes(:user)
      .order(score: :desc, updated_at: :asc, id: :asc)
  end

  # Question the admin is currently on (for admin-controlled mode)
  def current_admin_question
    questions.order(:position)[current_position - 1]
  end
end
