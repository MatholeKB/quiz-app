class PlaysController < ApplicationController
  before_action :require_login
  before_action :set_quiz
  before_action :set_session

  # Show the current question to the player
  def question
    if @quiz.admin_controls_flow?
      # Admin-controlled mode

      # If quiz is finished or admin moved beyond last question, send player to finish
      if @quiz.current_position > @quiz.questions.count || @quiz.finished?
        @session.completed! unless @session.completed?
        @session.save!
        redirect_to finish_quiz_play_path(@quiz)
        return
      end

      @question = @quiz.current_admin_question
      # Keep player session position in sync
      @session.update(current_position: @quiz.current_position)

      # Get existing answer for this question (if any)
      @answer = @session.answers.find_by(question: @question)
      @answered_current_question = @answer.present?
    else
      # Self-paced mode

      if @session.finished?
        redirect_to finish_quiz_play_path(@quiz)
        return
      end

      @question = @session.current_question
      @answer   = @session.answers.find_by(question: @question)
      @answered_current_question = @answer.present?
    end
  end

  # Handle answer submission
  def answer
    question =
      if @quiz.admin_controls_flow?
        @quiz.current_admin_question
      else
        @session.current_question
      end

    unless question
      redirect_to finish_quiz_play_path(@quiz)
      return
    end

    # If already answered this question, ignore double submission
    existing = @session.answers.find_by(question: question)
    if existing
      redirect_to question_quiz_play_path(@quiz)
      return
    end

    answer = @session.answers.build(question: question)

    case question.question_type
    when "multiple_choice"
      selected = params[:option_id].presence
      answer.selected_option_ids = selected ? [selected] : []

      correct_option = question.options.find_by(correct: true)
      answer.correct = selected.present? && correct_option && correct_option.id.to_s == selected
      answer.points  = answer.correct ? 1 : 0

    when "multiple_selection"
      selected = Array(params[:option_ids]).reject(&:blank?)
      answer.selected_option_ids = selected

      correct_ids = question.options.where(correct: true).pluck(:id).map(&:to_s)

      # 1 point per correct selected option
      correct_selected = selected & correct_ids
      answer.points = correct_selected.count

      # Mark overall "correct" if no wrong option selected
      wrong_selected = selected - correct_ids
      answer.correct = wrong_selected.empty?

    when "true_false"
      selected = params[:option_id].presence
      answer.selected_option_ids = selected ? [selected] : []

      correct_option = question.options.find_by(correct: true)
      answer.correct = selected.present? && correct_option && correct_option.id.to_s == selected
      answer.points  = answer.correct ? 1 : 0

    when "typed_response"
      answer.typed_response = params[:typed_response]
      answer.correct = false
      answer.points  = 0
    end

    answer.save!

    # Update total score
    @session.score += answer.points
    @session.save!

    # Do NOT advance position here; we want to show feedback on the same question
    redirect_to question_quiz_play_path(@quiz)
  end

  # Self-paced: move to next question
  def next
    unless @quiz.admin_controls_flow?
      if @session.current_position < @quiz.questions.count
        @session.current_position += 1
        @session.save!
      else
        # Finished
        @session.completed!
        @session.save!
        redirect_to finish_quiz_play_path(@quiz)
        return
      end
    end

    redirect_to question_quiz_play_path(@quiz)
  end

  # Final results page
  def finish
    @answers     = @session.answers.includes(:question)
    @leaderboard = @quiz.leaderboard
  end

  private

  def set_quiz
    @quiz = Quiz.find(params[:quiz_id])
  end

  def set_session
    @session = QuizSession.find_by!(quiz: @quiz, user: current_user)
  end
end
