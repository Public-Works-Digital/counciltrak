class Municipality < ApplicationRecord
  include Sluggable

  has_many :council_members, dependent: :destroy
  has_many :municipality_follows, dependent: :destroy
  has_many :followers, through: :municipality_follows, source: :user

  validates :name, presence: true
  validates :state, presence: true, length: { is: 2 }
  validates :slug, uniqueness: true
  validates :name, uniqueness: { scope: :state }

  enum :government_type, { mayor_council: 0, council_manager: 1, commission: 2 }

  scope :ordered, -> { order(:state, :name) }

  def to_param
    slug
  end

  private

  def slug_source
    "#{name} #{state}"
  end
end
