class CreateTrips < ActiveRecord::Migration[8.1]
  def change
    create_enum :transport_type, %i[bicycle car foot train bus other]

    create_table :trips do |t|
      t.enum :transport_type, enum_type: :transport_type, null: false

      t.timestamps
    end
  end
end
