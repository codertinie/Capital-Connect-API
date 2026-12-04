class FlightsSchedulesController < ApplicationController
  def create
    flight_schedule = FlightsSchedule.new(flight_schedule_params)
    if flight_schedule.save
      render json: flight_schedule, include: related_users, status: :created
    else
      render json: {
        status: "error",
        message: flight_schedule.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def index
    schedules = FlightsSchedule.all
    if current_user.student?
      schedules = schedules.where(student_id: current_user.id)
    elsif current_user.instructor?
      schedules = schedules.where(instructor_id: current_user.id)
    elsif params[:student_id].present? || params[:instructor_id].present?
      schedules = schedules.where(student_id: params[:student_id]) if params[:student_id].present?
      schedules = schedules.where(instructor_id: params[:instructor_id]) if params[:instructor_id].present?
    end
    render json: schedules, include: related_users
  end

  def show
    flight = FlightsSchedule.find_by(id: params[:id])
    if flight
      render json: flight, include: related_users
    else
      render json: { error: "Flight Schedule Not Found" }, status: :not_found
    end
  end

  def update
    flight_schedule = FlightsSchedule.find_by(id: params[:id])
    if flight_schedule && flight_schedule.update(flight_schedule_params)
      render json: flight_schedule, include: related_users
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

  def related_users
    {
      student: { only: [:id, :first_name, :last_name] },
      instructor: { only: [:id, :first_name, :last_name] }
    }
  end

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
