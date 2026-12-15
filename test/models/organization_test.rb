require "test_helper"

class OrganizationTest < ActiveSupport::TestCase
  test "requires unique slug and uses slug in to_param" do
    first = Organization.create!(
      name: "HMTC ITS",
      role: "Deputy Head of Documentation Bureau",
      slug: "hmtc-its"
    )
    assert_equal "hmtc-its", first.to_param

    duplicate = Organization.new(
      name: "Other Org",
      role: "Member",
      slug: "hmtc-its"
    )
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:slug], "has already been taken"
  end

  test "auto-generates slug from name when blank" do
    org = Organization.create!(name: "IDSECCONF 2024", role: "Head of Documentation Bureau")
    assert_equal "idsecconf-2024", org.slug
  end
end
