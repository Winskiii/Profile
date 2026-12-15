class Project < ApplicationRecord
  SLUG_FORMAT = /\A[a-z0-9]+(?:-[a-z0-9]+)*\z/

  enum :kind, { web: 0, mobile: 1, ml: 2, ar: 3, sap: 4 }, validate: true

  validates :title, :summary, presence: true
  validates :slug, presence: true, uniqueness: true, format: { with: SLUG_FORMAT }
  validates :repo_url, :live_url, format: { with: %r{\Ahttps://[^\s]+\z}, allow_blank: true }

  before_validation :generate_slug, if: -> { slug.blank? && title.present? }

  scope :ordered, -> { order(:position, :id) }
  scope :featured, -> { where(featured: true) }

  KIND_LABELS = { "web" => "Web", "mobile" => "Mobile", "ml" => "Machine learning", "ar" => "AR", "sap" => "SAP" }.freeze

  def to_param = slug

  def kind_label = KIND_LABELS.fetch(kind)

  # Optional screenshot dropped in app/assets/images/projects/<slug>.jpg
  def image_path = "projects/#{slug}.jpg"

  private
    def generate_slug
      self.slug = title.parameterize
    end
end
