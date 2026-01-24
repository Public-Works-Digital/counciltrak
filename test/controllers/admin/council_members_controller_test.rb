require "test_helper"

class Admin::CouncilMembersControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as users(:admin)
    @municipality = municipalities(:jersey_city)
  end

  test "redirects non-admin users" do
    sign_in_as users(:regular)
    get admin_municipality_council_members_path(@municipality)
    assert_redirected_to root_path
  end

  test "index" do
    get admin_municipality_council_members_path(@municipality)
    assert_response :success
    assert_match "Joel Brooks", response.body
  end

  test "show" do
    get admin_municipality_council_member_path(@municipality, council_members(:brooks))
    assert_response :success
  end

  test "new" do
    get new_admin_municipality_council_member_path(@municipality)
    assert_response :success
  end

  test "create with valid params" do
    assert_difference("CouncilMember.count") do
      post admin_municipality_council_members_path(@municipality), params: {
        council_member: { first_name: "New", last_name: "Member", title: "council_member", seat_type: "at_large" }
      }
    end
    assert_redirected_to admin_municipality_council_member_path(@municipality, CouncilMember.last)
  end

  test "create with invalid params" do
    assert_no_difference("CouncilMember.count") do
      post admin_municipality_council_members_path(@municipality), params: {
        council_member: { first_name: "", last_name: "" }
      }
    end
    assert_response :unprocessable_entity
  end

  test "edit" do
    get edit_admin_municipality_council_member_path(@municipality, council_members(:brooks))
    assert_response :success
  end

  test "update with valid params" do
    patch admin_municipality_council_member_path(@municipality, council_members(:brooks)), params: {
      council_member: { email: "mayor@jcnj.org" }
    }
    assert_redirected_to admin_municipality_council_member_path(@municipality, council_members(:brooks))
    assert_equal "mayor@jcnj.org", council_members(:brooks).reload.email
  end

  test "destroy" do
    member = council_members(:inactive_member)
    assert_difference("CouncilMember.count", -1) do
      delete admin_municipality_council_member_path(@municipality, member)
    end
    assert_redirected_to admin_municipality_council_members_path(@municipality)
  end
end
