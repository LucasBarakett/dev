use context dcic2024

include csv
include data-source

glucose = load-table:
  patient_id :: Number,
  glucose_level :: Number,
  date_time :: String,
  insulin_dose :: Number,
  exercise_duration :: Number,
  stress_level :: Number
  source: csv-table-file("glucose_levels.csv", default-options)
  sanitize patient_id using num-sanitizer
  sanitize glucose_level using num-sanitizer
  sanitize insulin_dose using num-sanitizer
  sanitize exercise_duration using num-sanitizer
  sanitize stress_level using num-sanitizer
end
