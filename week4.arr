use context dcic2024

songs = table: title :: String, duration-seconds :: Number, streams :: Number
  row: "Midnight Drive",      247,  2340000
  row: "Summer Waves",        183,  8920000
  row: "Electric Dreams",     312,  1560000
  row: "Quiet Morning",       198,  4230000
  row: "City Lights",         265,  6780000
  row: "Ocean Breeze",        224,  3450000
  row: "Neon Nights",         291,  5120000
  row: "Golden Hour",         176,  9870000
  row: "Velvet Sky",          258,  2890000
  row: "Echo Chamber",        203,  4560000
end




transform-column(songs, "duration-seconds", lam(s): s / 60 end)



fun total-listen-hours(r :: Row) -> Number:
    doc: "calculates total listening hours from duration and stream count"
    (r["duration-seconds"] * r["streams"]) / 3600
where:
    total-listen-hours(songs.row-n(0)) is (247 * 2340000) / 3600
    total-listen-hours(songs.row-n(3)) is (198 * 4230000) / 3600
end
build-column(songs, "total-hours", total-listen-hours)




fun new-streams(r :: Row) -> Number:
  doc: "calculates updated stream count"
  (r["streams"] * 1.1)
where:
  new-streams(songs.row-n(0)) is (2340000 * 1.1)
  new-streams(songs.row-n(3)) is (4230000 * 1.1)
end
  build-column(songs, "updated-streams", new-streams)



fun tier(r :: Row) -> String:
    doc: "calculates tier ranking based on stream number"
  if r["streams"] > 5000000:
  "Platinum"
  else if r["streams"] > 2000000:
    "Gold"
  else if r["streams"] < 2000000:
    "standard"
  end
end
build-column(songs, "ranking", tier)