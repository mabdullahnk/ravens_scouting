class AddDeletedAtToScoutingReports < ActiveRecord::Migration[8.1]
  def change
    add_column :scouting_reports, :deleted_at, :datetime
  end
end
