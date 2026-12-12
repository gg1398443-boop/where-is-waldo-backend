class Level < ApplicationRecord
  has_one_attached :image

  validates :avatar, attached: true, content_type: 'image/*',
end
