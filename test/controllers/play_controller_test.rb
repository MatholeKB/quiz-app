require "test_helper"

class PlayControllerTest < ActionDispatch::IntegrationTest
  test "should get question" do
    get play_question_url
    assert_response :success
  end

  test "should get answer" do
    get play_answer_url
    assert_response :success
  end

  test "should get finish" do
    get play_finish_url
    assert_response :success
  end
end
