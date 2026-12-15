class Experience < ApplicationRecord
  validates :company, :role, :starts_on, presence: true

  scope :ordered, -> { order(:position, starts_on: :desc) }
end
