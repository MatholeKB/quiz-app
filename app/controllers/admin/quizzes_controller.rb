module Admin
  class QuizzesController < ApplicationController
    before_action :require_admin
    before_action :set_quiz, only: [
      :show, :edit, :update, :destroy,
      :run, :next_question, :reset_flow
    ]

    def index
      @quizzes = Quiz.order(created_at: :desc)
    end

    # Leaderboard + details
    def show
      @sessions = @quiz.leaderboard
    end

    def new
      @quiz = Quiz.new
    end

    def create
      @quiz = Quiz.new(quiz_params)

      if @quiz.save
        redirect_to admin_quizzes_path, notice: "Quiz created."
      else
        flash.now[:alert] = "Could not create quiz."
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @quiz.update(quiz_params)
        redirect_to admin_quizzes_path, notice: "Quiz updated."
      else
        flash.now[:alert] = "Could not update quiz."
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @quiz.destroy
      redirect_to admin_quizzes_path, notice: "Quiz deleted."
    end

    # Admin "run quiz" screen
    def run
      @current_question = @quiz.current_admin_question
    end

    # Admin clicks "Next Question"
    def next_question
      total = @quiz.questions.count

      if @quiz.current_position < total
        # Move to next question, keep status live
        @quiz.update!(current_position: @quiz.current_position + 1, status: "live")
        redirect_to run_admin_quiz_path(@quiz)
      else
        # We were on the last question and admin clicked next → finish quiz
        @quiz.update!(current_position: total + 1, status: "finished")
        redirect_to admin_quiz_path(@quiz), notice: "Quiz marked as finished."
      end
    end

    # Reset quiz flow back to question 1
    def reset_flow
      @quiz.update!(current_position: 1, status: "live")
      redirect_to run_admin_quiz_path(@quiz)
    end

    private

    def set_quiz
      @quiz = Quiz.find(params[:id])
    end

    def quiz_params
      params.require(:quiz).permit(
        :title,
        :description,
        :status,
        :question_time_limit,
        :admin_controls_flow
      )
    end
  end
end
