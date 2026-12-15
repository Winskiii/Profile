class Message < ApplicationRecord
  normalizes :email, with: ->(email) { email.strip.downcase }
  normalizes :name, with: ->(name) { name.squish }
  normalizes :body, with: ->(body) { body.strip }

  validates :name, presence: true, length: { maximum: 100 }
  validates :email, presence: true, length: { maximum: 254 },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :body, presence: true, length: { minimum: 10, maximum: 5_000 }

  # Store only a salted hash of the sender's IP, never the IP itself.
  def self.hash_ip(ip)
    return if ip.blank?

    OpenSSL::HMAC.hexdigest("SHA256", Rails.application.secret_key_base, ip.to_s)
  end
end
