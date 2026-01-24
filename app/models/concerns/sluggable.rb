module Sluggable
  extend ActiveSupport::Concern

  included do
    before_validation :generate_slug, if: -> { slug.blank? }
    validates :slug, presence: true
  end

  private

  def generate_slug
    self.slug = slug_source.parameterize
  end

  def slug_source
    raise NotImplementedError, "#{self.class} must implement #slug_source"
  end
end
