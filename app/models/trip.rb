class Trip < ApplicationRecord
  enum :transport_type, %i[bicycle car foot train bus other].each_with_object({}) { |key, h| h[key] = key.to_s }
end
