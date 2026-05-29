require "test_helper"

class ScoutingReportTest < ActiveSupport::TestCase
  # Test that a fully valid report saves successfully
  test "valid report saves successfully" do
    report = ScoutingReport.new(
      player_name: "Lamar Jackson",
      position: "QB",
      college: "Louisville",
      grade: "Elite (1st Round)",
      evaluation: "Exceptional dual-threat quarterback with elite athleticism"
    )
    assert report.valid?
  end

  # Test each required field
  test "invalid without player name" do
    report = ScoutingReport.new(position: "QB", grade: "Elite (1st Round)", evaluation: "Great player with elite athleticism")
    assert_not report.valid?
    assert_includes report.errors[:player_name], "can't be blank"
  end

  test "invalid without position" do
    report = ScoutingReport.new(player_name: "Lamar Jackson", grade: "Elite (1st Round)", evaluation: "Great player with elite athleticism")
    assert_not report.valid?
    assert_includes report.errors[:position], "can't be blank"
  end

  test "invalid without grade" do
    report = ScoutingReport.new(player_name: "Lamar Jackson", position: "QB", evaluation: "Great player with elite athleticism")
    assert_not report.valid?
    assert_includes report.errors[:grade], "can't be blank"
  end

  test "invalid with short evaluation" do
    report = ScoutingReport.new(player_name: "Lamar Jackson", position: "QB", grade: "Elite (1st Round)", evaluation: "Too short")
    assert_not report.valid?
    assert_includes report.errors[:evaluation], "is too short (minimum is 20 characters)"
  end

  # Test soft delete
  test "soft delete sets deleted_at timestamp" do
    report = ScoutingReport.create!(
      player_name: "Lamar Jackson",
      position: "QB",
      grade: "Elite (1st Round)",
      evaluation: "Exceptional dual-threat quarterback with elite athleticism"
    )
    report.soft_delete
    assert_not_nil report.deleted_at
  end

  test "restore clears deleted_at timestamp" do
    report = ScoutingReport.create!(
      player_name: "Lamar Jackson",
      position: "QB",
      grade: "Elite (1st Round)",
      evaluation: "Exceptional dual-threat quarterback with elite athleticism"
    )
    report.soft_delete
    report.restore
    assert_nil report.deleted_at
  end

  test "soft deleted reports are excluded from default queries" do
    report = ScoutingReport.create!(
      player_name: "Lamar Jackson",
      position: "QB",
      grade: "Elite (1st Round)",
      evaluation: "Exceptional dual-threat quarterback with elite athleticism"
    )
    report.soft_delete
    assert_not_includes ScoutingReport.all, report
  end
end
