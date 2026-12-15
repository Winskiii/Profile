class Education < ApplicationRecord
  SLUG_FORMAT = /\A[a-z0-9]+(?:-[a-z0-9]+)*\z/

  validates :school, :degree, presence: true
  validates :slug, presence: true, uniqueness: true, format: { with: SLUG_FORMAT }

  before_validation :generate_slug, if: -> { slug.blank? && school.present? }

  scope :ordered, -> { order(:position, starts_on: :desc) }

  def to_param = slug

  private
    def generate_slug
      self.slug = school.parameterize
    end
end
