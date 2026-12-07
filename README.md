# Workout Log

A personal workout log built with Ruby on Rails. It tracks training
sessions — exercises, sets, reps, and weight — so progress is easy
to see over time.

This app started life in 2019 as my first Rails tutorial project
(a simple car CRUD app). In December 2026 I brought it back:
upgraded Ruby 2.6 to 4.0 and Rails 5.2 to 8.1, and I'm rebuilding
it into a workout log I actually use, following my 3x-a-week
full-body training plan.

## Tech stack

- Ruby 4.0.10
- Rails 8.1
- SQLite
- Propshaft, importmap, Turbo, Stimulus

## Running locally

    bundle install
    bin/rails db:prepare
    bin/rails server

Then visit http://localhost:3000

## Status

Work in progress — building in public as part of my web
development journey. Follow along at @web.dev.sam on Instagram.