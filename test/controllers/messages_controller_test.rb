require "test_helper"

class MessagesControllerTest < ActionDispatch::IntegrationTest
  fixtures :hosts, :users, :reservations, :chats
  test "should get _message_params" do
    get messages__message_params_url
    assert_response :success
  end

  # test "should create message" do
  #   chat = chats(:one)
  #   user = users(:elpepe)
  #   post session_path, params: { email: user.email, password: '123456' }


  # end
end
