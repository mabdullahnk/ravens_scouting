json.extract! scouting_report, :id, :player_name, :position, :college, :age, :height, :weight, :evaluation, :grade, :created_at, :updated_at
json.url scouting_report_url(scouting_report, format: :json)
