class FlightsSchedulesController < ApplicationController
  skip_before_action :authorized
  require 'twilio-ruby'

  def create 
    flight_schedule = FlightsSchedule.create!(flightSchedule_params)
    if flight_schedule
       # Send a WhatsApp message to the student
       send_whatsapp_message(flight_schedule)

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

  def destroy
    flight_schedule = FlightsSchedule.find_by(id: params[:id])
    flight_schedule.destroy
    head :no_content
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
    params.require(:flights_schedule).permit(:student_id, :aircraft, :date, :time, :instructor_id, :start_time, :stop_time, :destination, :duration)
  end

  def send_whatsapp_message(flight_schedule)
    # Set up the Twilio client
    client = Twilio::REST::Client.new(ENV['TWILIO_ACCOUNT_SID'], ENV['TWILIO_AUTH_TOKEN'])
  
    # Convert the time to a readable format
    nairobi_timezone = 'Africa/Nairobi'
    start_time = flight_schedule.start_time.in_time_zone(nairobi_timezone).strftime("%H:%M %p")
    stop_time = flight_schedule.stop_time.in_time_zone(nairobi_timezone).strftime("%H:%M %p")
  
    # Create a message to send to the student
    message_body = "Hi #{flight_schedule.student.first_name}! Your flight schedule has been created for #{flight_schedule.date.strftime("%B %d, %Y")} at #{start_time} to #{stop_time}. Your destination is #{flight_schedule.destination}. Notify #{flight_schedule.instructor.first_name} #{flight_schedule.instructor.last_name} in case of cancellation!"
  
    # Send the message using the Twilio API
    message = client.messages.create(
      from: 'whatsapp:+14155238886',
      to: "whatsapp:+254796318618",
      body: message_body
    )
  end
  
end
