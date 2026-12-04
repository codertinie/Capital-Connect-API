class BookingsController < ApplicationController
  def create
    booking = Booking.new(booking_params)
    if booking.save
      render json: booking, status: :created
    else
      render json: {
        status: "error",
        message: booking.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def index
    render json: Booking.all
  end

  def show
    booking = Booking.find_by(id: params[:id])
    if booking
      render json: booking
    else
      render json: { error: "Booking Not Found" }, status: :not_found
    end
  end

  private

  # Accept both the client's existing flat JSON and Rails-style nested JSON.
  def booking_params
    attributes = params.fetch(:booking, params).permit(
      :student_id, :date, :aircraft, :instructor_id,
      :destination, :destinationtype, :duration
    )
    attributes[:destination] ||= attributes.delete(:destinationtype)
    attributes
  end
end
