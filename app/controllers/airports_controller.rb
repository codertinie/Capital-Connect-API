class AirportsController < ApplicationController
  # skip_before_action :authorized

  def index
    render json: Airport.all
  end

  def show
    airport = Airport.find_by(id: params[:id])
    if airport
      render json: airport
    else
      render json: {error: "Airport Not Found"}, status: :not_found
    end
  end

  def create
    @airport = Airport.create(airport_params)

    if @airport.valid?
      render json:  @airport, status: :ok
    else
      render json: { status: 'error', message: @airport.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end

  end

  private
  
  def airport_params
    params.require(:airport).permit(:name, :code)
  end


end
