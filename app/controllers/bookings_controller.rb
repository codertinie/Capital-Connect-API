class BookingsController < ApplicationController
  def create
    attributes = booking_params
    attributes[:student_id] = current_user.id if current_user.student?
    booking = Booking.new(attributes)
    if booking.save
      render json: booking, include: related_users, status: :created
    else
      render json: {
        status: "error",
        message: booking.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def index
    bookings = Booking.all
    if current_user.student?
      bookings = bookings.where(student_id: current_user.id)
    elsif current_user.instructor?
      bookings = bookings.where(instructor_id: current_user.id)
    elsif params[:student_id].present? || params[:instructor_id].present?
      bookings = bookings.where(student_id: params[:student_id]) if params[:student_id].present?
      bookings = bookings.where(instructor_id: params[:instructor_id]) if params[:instructor_id].present?
    end
    render json: bookings, include: related_users
  end

  def show
    booking = Booking.find_by(id: params[:id])
    if booking
      render json: booking, include: related_users
    else
      render json: { error: "Booking Not Found" }, status: :not_found
    end
  end

  private

  def related_users
    {
      student: { only: [:id, :first_name, :last_name] },
      instructor: { only: [:id, :first_name, :last_name] }
    }
  end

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
