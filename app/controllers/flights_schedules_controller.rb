class FlightsSchedulesController < ApplicationController
  def create
    flight_schedule = FlightsSchedule.new(flight_schedule_params)
    if flight_schedule.save
      render json: flight_schedule, status: :created
    else
      render json: {
        status: "error",
        message: flight_schedule.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def index
    render json: FlightsSchedule.all
  end

  def show
    flight = FlightsSchedule.find_by(id: params[:id])
    if flight
      render json: flight
    else
      render json: { error: "Flight Schedule Not Found" }, status: :not_found
    end
  end

  def update
    flight_schedule = FlightsSchedule.find_by(id: params[:id])
    if flight_schedule && flight_schedule.update(flight_schedule_params)
      render json: flight_schedule
    elsif flight_schedule
      render json: {
        status: "error",
        message: flight_schedule.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    else
      render json: { error: "Flight Schedule Not Found" }, status: :not_found
    end
  end

  private

  # Accept both flat client payloads and nested Rails payloads.
  def flight_schedule_params
    attributes = params.fetch(:flight_schedule, params).permit(
      :student_id, :aircraft, :date, :time, :instructor_id,
      :destination, :duration, :start_time, :stop_time
    )
    attributes[:time] ||= attributes[:start_time]
    attributes
  end
end
