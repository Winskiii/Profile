require "test_helper"

class EducationTest < ActiveSupport::TestCase
  test "requires unique slug and uses slug in to_param" do
    first = Education.create!(
      school: "Institut Teknologi Sepuluh Nopember",
      degree: "Bachelor of Computer Science",
      slug: "its-surabaya"
    )
    assert_equal "its-surabaya", first.to_param

    duplicate = Education.new(
      school: "Another School",
      degree: "Degree",
      slug: "its-surabaya"
    )
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:slug], "has already been taken"
  end

  test "auto-generates slug from school when blank" do
    edu = Education.create!(school: "SMA Kolese Loyola", degree: "Senior High School, Science")
    assert_equal "sma-kolese-loyola", edu.slug
  end
end
