class Level < ApplicationRecord
  has_one_attached :image

  # https://github.com/igorkasyanchuk/active_storage_validations
  # (set up later...)
  # validates :avatar, attached: true, content_type: 'image/*'
end
