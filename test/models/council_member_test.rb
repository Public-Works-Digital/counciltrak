require "test_helper"

class CouncilMemberTest < ActiveSupport::TestCase
  test "valid council member" do
    cm = CouncilMember.new(
      municipality: municipalities(:jersey_city),
      first_name: "John",
      last_name: "Doe"
    )
    assert cm.valid?
  end

  test "requires first_name" do
    cm = CouncilMember.new(municipality: municipalities(:jersey_city), last_name: "Doe")
    assert_not cm.valid?
    assert_includes cm.errors[:first_name], "can't be blank"
  end

  test "requires last_name" do
    cm = CouncilMember.new(municipality: municipalities(:jersey_city), first_name: "John")
    assert_not cm.valid?
    assert_includes cm.errors[:last_name], "can't be blank"
  end

  test "generates slug from name" do
    cm = CouncilMember.new(
      municipality: municipalities(:jersey_city),
      first_name: "John",
      last_name: "Doe"
    )
    cm.valid?
    assert_equal "john-doe", cm.slug
  end

  test "slug must be unique per municipality" do
    cm = CouncilMember.new(
      municipality: municipalities(:jersey_city),
      first_name: "Joel",
      last_name: "Brooks",
      slug: "joel-brooks"
    )
    assert_not cm.valid?
    assert_includes cm.errors[:slug], "has already been taken"
  end

  test "full_name includes first and last" do
    assert_equal "Joel Brooks", council_members(:brooks).full_name
  end

  test "full_name includes suffix" do
    cm = CouncilMember.new(first_name: "John", last_name: "Doe", suffix: "Jr.")
    assert_equal "John Doe Jr.", cm.full_name
  end

  test "active scope returns only active members" do
    active = CouncilMember.active
    assert active.all?(&:active?)
    assert_not_includes active, council_members(:inactive_member)
  end

  test "to_param returns slug" do
    assert_equal "joel-brooks", council_members(:brooks).to_param
  end

  test "title enum" do
    assert council_members(:brooks).mayor?
  end

  test "seat_type enum" do
    assert council_members(:brooks).at_large?
    assert council_members(:ward_a).ward?
  end

  test "party enum" do
    assert council_members(:brooks).democrat?
  end
end
