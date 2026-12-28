class Experience < ApplicationRecord
  HTTPS_URL_FORMAT = %r{\Ahttps://[^\s]+\z}

  validates :company, :role, :starts_on, presence: true
  validates :url, :repo_url, format: { with: HTTPS_URL_FORMAT, allow_blank: true }

  scope :ordered, -> { order(:position, starts_on: :desc) }
end
