require 'rails_helper'

RSpec.describe "trips/edit", type: :view do
  let(:trip) {
    Trip.create!()
  }

  before(:each) do
    assign(:trip, trip)
  end

  it "renders the edit trip form" do
    render

    assert_select "form[action=?][method=?]", trip_path(trip), "post" do
    end
  end
end
