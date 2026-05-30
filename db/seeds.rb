ScoutingReport.unscoped.destroy_all

reports = [
  {
    player_name: "Lamar Jackson",
    position: "QB",
    college: "Louisville",
    age: 29,
    height: "6'2\"",
    weight: 205,
    grade: "10.0 (Generational Prospect; No. 1 Overall)",
    evaluation: "Generational dual-threat quarterback and two-time NFL MVP. Elite arm talent combined with unprecedented rushing ability for the position. Holds the NFL record for career rushing yards by a quarterback and single-season rushing yards. Exceptional football IQ, anticipation, and ability to extend plays. The most electrifying player in the league and a franchise cornerstone.",
    image: "lamar.png"
  },
  {
    player_name: "Kyle Hamilton",
    position: "S",
    college: "Notre Dame",
    age: 25,
    height: "6'4\"",
    weight: 218,
    grade: "9.5-9.9 (Hall of Fame Talent; Top-3 Overall)",
    evaluation: "Rare combination of size, athleticism, and football intelligence at the safety position. Two-time First-team All-Pro with elite range, coverage ability, and run-stopping instincts. Versatile enough to line up anywhere in the secondary. Projects as a cornerstone defensive piece for years to come.",
    image: "kham.png"
  }
]

reports.each do |report_data|
  image_file = report_data.delete(:image)
  report = ScoutingReport.create!(report_data)

  image_path = Rails.root.join("db/seeds/images/#{image_file}")
  if File.exist?(image_path)
    report.player_image.attach(
      io: File.open(image_path),
      filename: image_file,
      content_type: "image/jpeg"
    )
  end
end