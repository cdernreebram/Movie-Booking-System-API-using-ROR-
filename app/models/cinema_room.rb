class CinemaRoom < ApplicationRecord
  belongs_to :cinema
  belongs_to :cinema_room_type
  has_many :seats
end
