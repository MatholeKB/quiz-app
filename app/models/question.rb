class Question < ApplicationRecord
  belongs_to :quiz
  has_many   :options, dependent: :destroy
  has_many   :answers, dependent: :destroy

  accepts_nested_attributes_for :options,
                                allow_destroy: true,
                                reject_if: ->(attrs) { attrs["text"].blank? }

  enum :question_type, {
    multiple_choice:    "multiple_choice",
    multiple_selection: "multiple_selection",
    true_false:         "true_false",
    typed_response:     "typed_response"
  }

  validates :content, presence: true

  before_create :set_default_position

  private

  def set_default_position
    if position.blank?
      self.position = (quiz.questions.maximum(:position) || 0) + 1
    end
  end
end
