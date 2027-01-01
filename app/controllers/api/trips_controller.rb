module API
  class TripsController < ApplicationController
    skip_forgery_protection

    def create
      trip = Trip.new(trip_params)

      if trip.save
        render json: trip
      else
        render json: {errors: trip.errors}, status: :unprocessable_content
      end
    end

    private

    def trip_params
      params.require(:trip).permit(:transport_type)
    end

    attr_reader :trip
  end
end
