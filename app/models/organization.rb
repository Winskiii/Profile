class Organization < ApplicationRecord
  validates :name, :role, presence: true

  scope :ordered, -> { order(:position, :id) }
end
