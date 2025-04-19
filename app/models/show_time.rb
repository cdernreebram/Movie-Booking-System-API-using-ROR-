class ShowTime < ApplicationRecord
  belongs_to :movie
  belongs_to :cinema
  has_many :tickets
end
