class Education < ApplicationRecord
  validates :school, :degree, presence: true

  scope :ordered, -> { order(:position, starts_on: :desc) }
end
