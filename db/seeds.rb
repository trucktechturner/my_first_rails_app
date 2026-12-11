exercise_names = [
  "Barbell Back Squat",
  "Dumbbell Floor Press",
  "One-Arm Dumbbell Row",
  "Kettlebell Swing",
  "Dead Bug",
  "Barbell Romanian Deadlift",
  "Barbell Overhead Press",
  "Dumbbell Split Squat",
  "Dumbbell Hammer Curl",
  "Standing Calf Raise",
  "Farmer Carry",
  "Barbell Deadlift",
  "Kettlebell Goblet Squat",
  "Push-Ups",
  "Barbell Bent-Over Row",
  "Plank"
]

exercise_names.each do |name|
  Exercise.find_or_create_by!(name: name)
end

puts "Exercises: #{Exercise.count}"