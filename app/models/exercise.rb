class Exercise < ApplicationRecord
  has_many :workout_sets, dependent: :restrict_with_error
  has_many :workouts, through: :workout_sets

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end