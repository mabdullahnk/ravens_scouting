class ScoutingReport < ApplicationRecord
  has_one_attached :player_image

  # Default scope hides deleted records from all queries
  default_scope { where(deleted_at: nil) }

  validates :player_name, presence: true
  validates :position, presence: true
  validates :grade, presence: true
  validates :evaluation, presence: true, length: { minimum: 20 }

  def soft_delete
    update(deleted_at: Time.current)
  end

  def restore
    update(deleted_at: nil)
  end
end
