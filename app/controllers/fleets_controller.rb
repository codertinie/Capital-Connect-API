class FleetsController < ApplicationController

  def index
    render json: Fleet.all
  end

  def show
    aircraft = Fleet.find_by(id: params[:id])
    if aircraft
      render json: aircraft
    else
      render json: {error: "Aircraft Not Found"}, status: :not_found
    end
  end

  def create
    @aircraft = Fleet.create(aircraft_params)

    if @aircraft.valid?
      render json:  @aircraft, status: :ok
    else
      render json: { status: 'error', message: @aircraft.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end

  end

  private
  
  def aircraft_params
    params.require(:aircraft).permit(:model, :registration)
  end
end
