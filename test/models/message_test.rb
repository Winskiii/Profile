require "test_helper"

class MessageTest < ActiveSupport::TestCase
  test "valid message saves and normalizes fields" do
    message = Message.new(
      name: "  Jane   Doe ",
      email: "  JANE@Example.COM ",
      body: "  Hello Winston, I would like to discuss an SAP consulting role.  "
    )
    assert message.valid?, message.errors.full_messages.join(", ")
    assert_equal "Jane Doe", message.name
    assert_equal "jane@example.com", message.email
    assert_equal "Hello Winston, I would like to discuss an SAP consulting role.", message.body
  end

  test "requires name, valid email, and body of at least 10 characters" do
    message = Message.new(name: "", email: "not-an-email", body: "short")
    assert_not message.valid?
    assert_includes message.errors[:name], "can't be blank"
    assert_includes message.errors[:email], "is invalid"
    assert_includes message.errors[:body], "is too short (minimum is 10 characters)"
  end

  test "rejects overly long body" do
    message = Message.new(name: "Jane", email: "jane@example.com", body: "a" * 5_001)
    assert_not message.valid?
    assert message.errors[:body].any?
  end

  test "hash_ip returns deterministic HMAC digest and never returns raw IP" do
    digest1 = Message.hash_ip("203.0.113.42")
    digest2 = Message.hash_ip("203.0.113.42")
    other   = Message.hash_ip("203.0.113.43")

    assert_equal digest1, digest2
    assert_not_equal digest1, other
    assert_not_includes digest1, "203.0.113.42"
    assert_equal 64, digest1.length
    assert_nil Message.hash_ip("")
  end
end
