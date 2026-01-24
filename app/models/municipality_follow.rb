class MunicipalityFollow < ApplicationRecord
  belongs_to :user
  belongs_to :municipality

  validates :user_id, uniqueness: { scope: :municipality_id }
end
