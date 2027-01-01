module Views
  module Trips
    class Index < Base
      attr_reader :trips

      def initialize(trips:)
        @trips = trips
      end

      def view_template
        render Components::Layout do
          h1 { "hi" }
          h2 { "trip count: #{trips.count}" }
        end
      end
    end
  end
end
