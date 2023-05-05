class FlightsSchedulesController < ApplicationController
  skip_before_action :authorized

  def create 
    flight_schedule = FlightsSchedule.create!(flightSchedule_params)
    if flight_schedule
      render json: flight_schedule, status: :created
    else
      render json: { status: 'error', message: flight_schedule.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  def index
    render json: FlightsSchedule.all
  end

  def show
    @flight = FlightsSchedule.find_by(id: params[:id])
    if @flight
      render json: @flight
    else
      render json: {error: "Flight Schedule Not found"}, status: :not_found
    end
  end

  def update
    flight_schedule = FlightsSchedule.find_by(id: params[:id])
    if flight_schedule
      flight_schedule.update!(flightSchedule_params)
    else
      render json: { status: 'update failed', message: flight_schedule.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  private

  def flightSchedule_params
    params.require(:flight_schedule).permit(:student_id, :aircraft, :date, :time, :instructor_id, :start_time, :stop_time, :destination, :duration)
  end
end
