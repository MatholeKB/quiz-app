module Admin
  class QuestionsController < ApplicationController
    before_action :require_admin
    before_action :set_quiz
    before_action :set_question, only: [:edit, :update, :destroy]

    def index
      @questions = @quiz.questions
    end

    def new
      @question = @quiz.questions.new
      build_default_options
    end

    def create
      @question = @quiz.questions.new(question_params)

      if @question.save
        redirect_to admin_quiz_questions_path(@quiz), notice: "Question created."
      else
        build_default_options
        flash.now[:alert] = "Could not create question."
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      build_default_options if @question.options.empty?
    end

    def update
      if @question.update(question_params)
        redirect_to admin_quiz_questions_path(@quiz), notice: "Question updated."
      else
        flash.now[:alert] = "Could not update question."
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @question.destroy
      redirect_to admin_quiz_questions_path(@quiz), notice: "Question deleted."
    end

    private

    def set_quiz
      @quiz = Quiz.find(params[:quiz_id])
    end

    def set_question
      @question = @quiz.questions.find(params[:id])
    end

    def question_params
      params.require(:question).permit(
        :content,
        :question_type,
        :time_limit,
        :position,
        options_attributes: [:id, :text, :correct, :_destroy]
      )
    end

    def build_default_options
      (4 - @question.options.size).times { @question.options.build }
    end
  end
end
