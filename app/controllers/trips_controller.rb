class TripsController < ApplicationController
  def index
    render Views::Trips::Index.new(trips: Trip.all)
  end
end
