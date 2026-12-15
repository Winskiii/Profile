class Organization < ApplicationRecord
  SLUG_FORMAT = /\A[a-z0-9]+(?:-[a-z0-9]+)*\z/

  validates :name, :role, presence: true
  validates :slug, presence: true, uniqueness: true, format: { with: SLUG_FORMAT }

  before_validation :generate_slug, if: -> { slug.blank? && name.present? }

  scope :ordered, -> { order(:position, :id) }

  def to_param = slug

  private
    def generate_slug
      self.slug = name.parameterize
    end
end
