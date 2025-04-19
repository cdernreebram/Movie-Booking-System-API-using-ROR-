class Cinema < ApplicationRecord
    has_many :movies
    has_many :cinema_rooms
    has_many :show_times
end
  