class CreateWorkouts < ActiveRecord::Migration[8.1]
  def change
    create_table :workouts do |t|
      t.date :performed_on
      t.string :day_type
      t.text :notes

      t.timestamps
    end
  end
end
