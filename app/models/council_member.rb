class CouncilMember < ApplicationRecord
  include Sluggable

  belongs_to :municipality

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :slug, uniqueness: { scope: :municipality_id }

  enum :title, { council_member: 0, council_president: 1, mayor: 2, vice_president: 3 }
  enum :seat_type, { ward: 0, at_large: 1 }
  enum :party, { democrat: 0, republican: 1, independent: 2, other: 3 }

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(:last_name, :first_name) }

  def full_name
    [first_name, last_name, suffix].compact_blank.join(" ")
  end

  def to_param
    slug
  end

  private

  def slug_source
    "#{first_name} #{last_name}"
  end
end
