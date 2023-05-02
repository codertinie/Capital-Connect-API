class BookingsController < ApplicationController
  skip_before_action :authorized

  def create
    booking = Booking.create!(booking_params)
    if booking
      render json: booking, status: :created
    else
      render json: { status: 'error', message: booking.errors.full_messages.join(', ') }, status: :unprocessable_entity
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
      render json: {error: "No Such booking fund"}, status: :not_found
    end
  end

  private

  def booking_params
    params.require(:booking).permit(:student_id, :date, :aircraft, :instructor_id, :destinationtype, :duration)
  end

end
