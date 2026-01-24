require "test_helper"

class MunicipalityTest < ActiveSupport::TestCase
  test "valid municipality" do
    m = Municipality.new(name: "Trenton", state: "NJ")
    assert m.valid?
  end

  test "requires name" do
    m = Municipality.new(state: "NJ")
    assert_not m.valid?
    assert_includes m.errors[:name], "can't be blank"
  end

  test "requires state" do
    m = Municipality.new(name: "Test")
    assert_not m.valid?
    assert_includes m.errors[:state], "can't be blank"
  end

  test "state must be 2 characters" do
    m = Municipality.new(name: "Test", state: "New Jersey")
    assert_not m.valid?
    assert_includes m.errors[:state], "is the wrong length (should be 2 characters)"
  end

  test "generates slug from name and state" do
    m = Municipality.new(name: "New York", state: "NY")
    m.valid?
    assert_equal "new-york-ny", m.slug
  end

  test "slug must be unique" do
    m = Municipality.new(name: "Jersey City", state: "NJ", slug: "jersey-city-nj")
    assert_not m.valid?
    assert_includes m.errors[:slug], "has already been taken"
  end

  test "name must be unique per state" do
    m = Municipality.new(name: "Jersey City", state: "NJ")
    assert_not m.valid?
    assert_includes m.errors[:name], "has already been taken"
  end

  test "to_param returns slug" do
    assert_equal "jersey-city-nj", municipalities(:jersey_city).to_param
  end

  test "government_type enum" do
    m = municipalities(:jersey_city)
    assert m.mayor_council?
  end

  test "has many council_members" do
    assert municipalities(:jersey_city).council_members.count >= 2
  end

  test "has many followers through municipality_follows" do
    assert_includes municipalities(:jersey_city).followers, users(:regular)
  end

  test "ordered scope sorts by state and name" do
    ordered = Municipality.ordered
    assert_equal ordered, ordered.sort_by { |m| [m.state, m.name] }
  end
end
