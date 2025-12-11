class QuizzesController < ApplicationController
  before_action :require_login

  def index
    @quizzes = Quiz.where(status: [:lobby, :live, :finished])
  end

  def show
    @quiz = Quiz.find(params[:id])
    @sessions = @quiz.leaderboard
  end

  def join
    quiz = Quiz.find(params[:id])

    session = QuizSession.find_or_create_by!(quiz: quiz, user: current_user) do |qs|
      qs.status = "in_progress"
      qs.current_position = 1
      qs.score = 0
    end

    redirect_to question_quiz_play_path(quiz)
  end
end
