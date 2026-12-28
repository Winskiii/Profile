require "test_helper"

class ExperienceTest < ActiveSupport::TestCase
  test "accepts valid https urls and rejects javascript or http urls" do
    valid = Experience.new(
      company: "Tagih.in",
      role: "Founder & Web Developer",
      starts_on: Date.new(2026, 12, 1),
      url: "https://tagihin-wjs.vercel.app/",
      repo_url: "https://github.com/Winskiii/Tagih.in"
    )
    assert valid.valid?, valid.errors.full_messages.join(", ")

    invalid = Experience.new(
      company: "Evil Corp",
      role: "Tester",
      starts_on: Date.new(2026, 12, 1),
      url: "javascript:alert(1)",
      repo_url: "http://insecure.example"
    )
    assert_not invalid.valid?
    assert invalid.errors[:url].any?
    assert invalid.errors[:repo_url].any?
  end
end
