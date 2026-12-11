class WorkoutSetsController < ApplicationController
  before_action :set_workout_set, only: %i[ show edit update destroy ]

  # GET /workout_sets or /workout_sets.json
  def index
    @workout_sets = WorkoutSet.all
  end

  # GET /workout_sets/1 or /workout_sets/1.json
  def show
  end

  # GET /workout_sets/new
  def new
    @workout_set = WorkoutSet.new
  end

  # GET /workout_sets/1/edit
  def edit
  end

  # POST /workout_sets or /workout_sets.json
  def create
    @workout_set = WorkoutSet.new(workout_set_params)

    respond_to do |format|
      if @workout_set.save
        format.html { redirect_to @workout_set, notice: "Workout set was successfully created." }
        format.json { render :show, status: :created, location: @workout_set }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @workout_set.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /workout_sets/1 or /workout_sets/1.json
  def update
    respond_to do |format|
      if @workout_set.update(workout_set_params)
        format.html { redirect_to @workout_set, notice: "Workout set was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @workout_set }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @workout_set.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /workout_sets/1 or /workout_sets/1.json
  def destroy
    @workout_set.destroy!

    respond_to do |format|
      format.html { redirect_to workout_sets_path, notice: "Workout set was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_workout_set
      @workout_set = WorkoutSet.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def workout_set_params
      params.expect(workout_set: [ :workout_id, :exercise_id, :set_number, :reps, :weight ])
    end
end
