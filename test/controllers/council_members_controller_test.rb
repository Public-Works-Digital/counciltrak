require "test_helper"

class CouncilMembersControllerTest < ActionDispatch::IntegrationTest
  test "show is publicly accessible" do
    get municipality_council_member_path(municipalities(:jersey_city), council_members(:brooks))
    assert_response :success
  end

  test "show displays council member details" do
    get municipality_council_member_path(municipalities(:jersey_city), council_members(:brooks))
    assert_match "Joel Brooks", response.body
    assert_match "Mayor", response.body
  end

  test "show returns 404 for nonexistent member" do
    get municipality_council_member_path(municipalities(:jersey_city), id: "nonexistent")
    assert_response :not_found
  end
end
