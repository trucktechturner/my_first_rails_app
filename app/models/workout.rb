class Workout < ApplicationRecord
  has_many :workout_sets, dependent: :destroy
  has_many :exercises, through: :workout_sets

  validates :performed_on, presence: true
  validates :day_type, inclusion: { in: %w[A B C] }
end