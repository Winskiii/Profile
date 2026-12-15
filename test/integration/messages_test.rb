require "test_helper"

class MessagesTest < ActionDispatch::IntegrationTest
  TURBO_HEADERS = { "Accept" => "text/vnd.turbo-stream.html" }.freeze

  test "POST /messages saves valid message with hashed IP and renders Turbo Stream thank-you" do
    assert_difference -> { Message.count }, 1 do
      post messages_path,
           params: {
             message: {
               name: "Recruiter Name",
               email: "recruiter@company.com",
               body: "We have an open SAP ABAP consulting position in Jakarta."
             }
           },
           headers: TURBO_HEADERS
    end

    assert_response :success
    assert_includes response.body, "Message received"

    saved = Message.last
    assert_equal "Recruiter Name", saved.name
    assert_equal "recruiter@company.com", saved.email
    assert saved.ip_hash.present?
    assert_not_equal "127.0.0.1", saved.ip_hash
  end

  test "POST /messages rejects invalid message with 422 and inline errors" do
    assert_no_difference -> { Message.count } do
      post messages_path,
           params: { message: { name: "", email: "bad", body: "hi" } },
           headers: TURBO_HEADERS
    end

    assert_response :unprocessable_entity
    assert_includes response.body, "field__error"
  end

  test "POST /messages silently discards honeypot submissions without saving" do
    assert_no_difference -> { Message.count } do
      post messages_path,
           params: {
             website: "https://spam.example",
             message: {
               name: "Spam Bot",
               email: "bot@spam.example",
               body: "Buy cheap links right now from our amazing site!"
             }
           },
           headers: TURBO_HEADERS
    end

    assert_response :success
    assert_includes response.body, "Message received"
  end

  test "POST /messages enforces rate limit after 5 requests within 10 minutes" do
    5.times do |i|
      post messages_path,
           params: {
             message: {
               name: "Sender #{i}",
               email: "sender#{i}@example.com",
               body: "This is a legitimate inquiry number #{i} about SAP work."
             }
           },
           headers: TURBO_HEADERS
      assert_response :success
    end

    assert_no_difference -> { Message.count } do
      post messages_path,
           params: {
             message: {
               name: "Sender 6",
               email: "sender6@example.com",
               body: "This sixth message within ten minutes should be rate limited."
             }
           },
           headers: TURBO_HEADERS
    end

    assert_response :too_many_requests
    assert_includes response.body, "Rate limit reached"
  end

  test "MessageMailer builds notification email with correct to, from, and reply_to" do
    message = Message.create!(
      name: "Hiring Manager",
      email: "hiring@sap-partner.example",
      body: "Interested in discussing an SAP ABAP consultant position."
    )
    email = MessageMailer.notification(message)

    assert_equal [ Site.email ], email.to
    assert_equal [ Site.email ], email.from
    assert_equal [ "hiring@sap-partner.example" ], email.reply_to
    assert_includes email.subject, "Hiring Manager"
  end
end
