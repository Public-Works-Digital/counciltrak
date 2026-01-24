require "test_helper"

class Admin::UsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as users(:admin)
  end

  test "redirects non-admin users" do
    sign_in_as users(:regular)
    get admin_users_path
    assert_redirected_to root_path
  end

  test "index" do
    get admin_users_path
    assert_response :success
    assert_match "Admin User", response.body
  end

  test "show" do
    get admin_user_path(users(:admin))
    assert_response :success
  end

  test "new" do
    get new_admin_user_path
    assert_response :success
  end

  test "create with valid params" do
    assert_difference("User.count") do
      post admin_users_path, params: {
        user: { name: "New User", email_address: "new@example.com", password: "password", password_confirmation: "password", role: "user" }
      }
    end
    assert_redirected_to admin_user_path(User.last)
  end

  test "create with invalid params" do
    assert_no_difference("User.count") do
      post admin_users_path, params: {
        user: { name: "", email_address: "" }
      }
    end
    assert_response :unprocessable_entity
  end

  test "edit" do
    get edit_admin_user_path(users(:regular))
    assert_response :success
  end

  test "update with valid params" do
    patch admin_user_path(users(:regular)), params: {
      user: { name: "Updated Name" }
    }
    assert_redirected_to admin_user_path(users(:regular))
    assert_equal "Updated Name", users(:regular).reload.name
  end

  test "update without password does not clear password" do
    patch admin_user_path(users(:regular)), params: {
      user: { name: "Updated", password: "", password_confirmation: "" }
    }
    assert_redirected_to admin_user_path(users(:regular))
    # User can still authenticate with old password
    assert users(:regular).reload.authenticate("password")
  end

  test "destroy" do
    user = users(:regular)
    assert_difference("User.count", -1) do
      delete admin_user_path(user)
    end
    assert_redirected_to admin_users_path
  end
end
