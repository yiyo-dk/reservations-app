require "test_helper"

class UserTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
  test "Should not save without name" do
    user = User.new(email:"pepito@hotmail.com" ,password: "123456", password_confirmation: "123456")
    
    result = user.save

    assert_not result, "Saved user without a username"
  end

  test "Should not save without password" do
    user = User.new(email:"pepito@hotmail.com", username: "pepito", password_confirmation:"123456")
    
    result = user.save

    assert_not result, "Saved user without a password"
  end

  test "Should not save without password_confirmation" do
    user = User.new(email:"pepito@hotmail.com", username: "pepito",password: "123456")
    
    result = user.save

    assert_not result, "Saved user without a password_confirmation"
  end

  test "Should not save with password != password_confirmation" do
    user = User.new(email:"pepito@hotmail.com", username: "pepito", password: "123456", password_confirmation:"123")
    
    result = user.save

    assert_not result, "Saved user with a password_confirmation != password"
  end

  test "Should not save without email" do
    user = User.new(username: "pepito",password: "123456", password_confirmation:"123456")
    
    result = user.save

    assert_not result, "Saved user without a password confirmation"
  end


end
