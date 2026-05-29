class ScoutingReport < ApplicationRecord
    has_one_attached :player_image

    validates :player_name, presence: true
    validates :position, presence: true
    validates :grade, presence: true
    validates :evaluation, presence: true, length: { minimum: 20 }
end
