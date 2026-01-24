require "test_helper"

class MunicipalityFollowTest < ActiveSupport::TestCase
  test "valid follow" do
    follow = MunicipalityFollow.new(user: users(:admin), municipality: municipalities(:jersey_city))
    assert follow.valid?
  end

  test "user can only follow a municipality once" do
    follow = MunicipalityFollow.new(user: users(:regular), municipality: municipalities(:jersey_city))
    assert_not follow.valid?
    assert_includes follow.errors[:user_id], "has already been taken"
  end

  test "default notifications_enabled is true" do
    follow = MunicipalityFollow.create!(user: users(:admin), municipality: municipalities(:hoboken))
    assert follow.notifications_enabled?
  end
end
