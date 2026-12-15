require "test_helper"

class ProjectTest < ActiveSupport::TestCase
  test "requires unique slug and uses slug in to_param" do
    first = Project.create!(
      title: "Custom ALV Report",
      slug: "custom-alv-report",
      summary: "Financial reporting program in SAP ABAP.",
      kind: :sap
    )
    assert_equal "custom-alv-report", first.to_param

    duplicate = Project.new(
      title: "Another Report",
      slug: "custom-alv-report",
      summary: "Duplicate slug test.",
      kind: :sap
    )
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:slug], "has already been taken"
  end

  test "auto-generates slug from title when blank" do
    project = Project.create!(
      title: "Palm Oil Ripeness Model",
      summary: "YOLOv12s detection model.",
      kind: :ml
    )
    assert_equal "palm-oil-ripeness-model", project.slug
  end

  test "rejects invalid slug characters and non-https urls" do
    project = Project.new(
      title: "Bad Project",
      slug: "Bad Slug!",
      summary: "Invalid slug and URL.",
      kind: :web,
      live_url: "javascript:alert(1)"
    )
    assert_not project.valid?
    assert project.errors[:slug].any?
    assert project.errors[:live_url].any?
  end
end
