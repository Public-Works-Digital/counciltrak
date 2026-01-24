require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "valid user" do
    user = User.new(name: "Test", email_address: "test@test.com", password: "password")
    assert user.valid?
  end

  test "requires name" do
    user = User.new(email_address: "test@test.com", password: "password")
    assert_not user.valid?
    assert_includes user.errors[:name], "can't be blank"
  end

  test "requires email" do
    user = User.new(name: "Test", password: "password")
    assert_not user.valid?
    assert_includes user.errors[:email_address], "can't be blank"
  end

  test "email must be unique" do
    user = User.new(name: "Test", email_address: users(:admin).email_address, password: "password")
    assert_not user.valid?
    assert_includes user.errors[:email_address], "has already been taken"
  end

  test "downcases and strips email_address" do
    user = User.new(email_address: " DOWNCASED@EXAMPLE.COM ")
    assert_equal("downcased@example.com", user.email_address)
  end

  test "default role is user" do
    user = User.new
    assert_equal "user", user.role
  end

  test "admin? returns true for admin role" do
    assert users(:admin).admin?
  end

  test "admin? returns false for user role" do
    assert_not users(:regular).admin?
  end

  test "has many municipality_follows" do
    assert_respond_to users(:regular), :municipality_follows
  end

  test "has many municipalities through follows" do
    assert_includes users(:regular).municipalities, municipalities(:jersey_city)
  end
end
