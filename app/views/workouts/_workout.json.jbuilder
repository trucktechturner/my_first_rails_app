json.extract! workout, :id, :performed_on, :day_type, :notes, :created_at, :updated_at
json.url workout_url(workout, format: :json)
