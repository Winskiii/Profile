require "net/http"
require "json"

# Sends contact notifications over HTTPS (port 443) via Resend's API.
# Works on Render's Free Tier where outbound SMTP ports (25/465/587) are blocked.
class ResendNotifier
  ENDPOINT = URI("https://api.resend.com/emails").freeze

  def self.configured?
    ENV["RESEND_API_KEY"].present?
  end

  def self.deliver(message)
    http = Net::HTTP.new(ENDPOINT.host, ENDPOINT.port)
    http.use_ssl = true
    http.open_timeout = 5
    http.read_timeout = 5

    request = Net::HTTP::Post.new(ENDPOINT)
    request["Authorization"] = "Bearer #{ENV['RESEND_API_KEY']}"
    request["Content-Type"] = "application/json"
    request.body = JSON.generate(
      from: ENV.fetch("RESEND_FROM", "Winston Portfolio <onboarding@resend.dev>"),
      to: [ Site.email ],
      reply_to: message.email,
      subject: "[Portfolio] New message from #{message.name}",
      text: "New contact form message from #{message.name} (#{message.email}):\n\n#{message.body}\n\n--\nSent via #{Site.base_url}"
    )

    response = http.request(request)
    unless response.is_a?(Net::HTTPSuccess)
      raise "Resend API returned #{response.code}: #{response.body}"
    end

    Rails.logger.info("[Contact] Notification email sent via Resend for Message ##{message.id}")
    response
  end
end
