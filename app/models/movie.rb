class Movie < ApplicationRecord
  belongs_to :movie_type
  belongs_to :cinema
  has_many :show_times
end
