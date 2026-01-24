require "test_helper"

class Admin::MunicipalitiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in_as users(:admin)
  end

  test "redirects non-admin users" do
    sign_in_as users(:regular)
    get admin_municipalities_path
    assert_redirected_to root_path
  end

  test "redirects unauthenticated users" do
    sign_out
    get admin_municipalities_path
    assert_redirected_to new_session_path
  end

  test "index" do
    get admin_municipalities_path
    assert_response :success
    assert_match "Jersey City", response.body
  end

  test "show" do
    get admin_municipality_path(municipalities(:jersey_city))
    assert_response :success
    assert_match "Jersey City", response.body
  end

  test "new" do
    get new_admin_municipality_path
    assert_response :success
  end

  test "create with valid params" do
    assert_difference("Municipality.count") do
      post admin_municipalities_path, params: {
        municipality: { name: "Newark", state: "NJ", county: "Essex" }
      }
    end
    assert_redirected_to admin_municipality_path(Municipality.last)
  end

  test "create with invalid params" do
    assert_no_difference("Municipality.count") do
      post admin_municipalities_path, params: {
        municipality: { name: "", state: "" }
      }
    end
    assert_response :unprocessable_entity
  end

  test "edit" do
    get edit_admin_municipality_path(municipalities(:jersey_city))
    assert_response :success
  end

  test "update with valid params" do
    patch admin_municipality_path(municipalities(:jersey_city)), params: {
      municipality: { population: 300000 }
    }
    assert_redirected_to admin_municipality_path(municipalities(:jersey_city))
    assert_equal 300000, municipalities(:jersey_city).reload.population
  end

  test "update with invalid params" do
    patch admin_municipality_path(municipalities(:jersey_city)), params: {
      municipality: { name: "" }
    }
    assert_response :unprocessable_entity
  end

  test "destroy" do
    municipality = municipalities(:hoboken)
    assert_difference("Municipality.count", -1) do
      delete admin_municipality_path(municipality)
    end
    assert_redirected_to admin_municipalities_path
  end
end
