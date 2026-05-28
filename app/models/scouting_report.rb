class ScoutingReport < ApplicationRecord
    validates :player_name, presence: true
    validates :position, presence: true
    validates :grade, presence: true
    validates :evaluation, presence: true, length: { minimum: 20 }
end
