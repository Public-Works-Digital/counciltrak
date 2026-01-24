require "test_helper"

class MunicipalitiesControllerTest < ActionDispatch::IntegrationTest
  test "index is publicly accessible" do
    get municipalities_path
    assert_response :success
  end

  test "index shows municipalities" do
    get municipalities_path
    assert_match "Jersey City", response.body
  end

  test "show is publicly accessible" do
    get municipality_path(municipalities(:jersey_city))
    assert_response :success
  end

  test "show displays municipality details" do
    get municipality_path(municipalities(:jersey_city))
    assert_match "Jersey City", response.body
    assert_match "NJ", response.body
  end

  test "show displays active council members" do
    get municipality_path(municipalities(:jersey_city))
    assert_match "Joel Brooks", response.body
    assert_match "Denise Ridley", response.body
  end

  test "show does not display inactive council members" do
    get municipality_path(municipalities(:jersey_city))
    assert_no_match "Former Member", response.body
  end

  test "show returns 404 for nonexistent municipality" do
    get municipality_path(id: "nonexistent")
    assert_response :not_found
  end
end
