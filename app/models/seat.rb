class Seat < ApplicationRecord
  belongs_to :cinema_room
  belongs_to :seat_type
end
