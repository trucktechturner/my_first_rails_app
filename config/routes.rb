Rails.application.routes.draw do
  resources :workout_sets
  resources :exercises
  resources :workouts
  root 'workouts#index'
  resources :cars
end
