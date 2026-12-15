class SkillGroup < ApplicationRecord
  validates :name, presence: true, uniqueness: true

  scope :ordered, -> { order(:position, :id) }
end
