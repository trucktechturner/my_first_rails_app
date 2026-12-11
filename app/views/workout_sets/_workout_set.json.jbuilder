json.extract! workout_set, :id, :workout_id, :exercise_id, :set_number, :reps, :weight, :created_at, :updated_at
json.url workout_set_url(workout_set, format: :json)
