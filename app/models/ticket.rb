class Ticket < ApplicationRecord
  belongs_to :show_time
  belongs_to :seat
  belongs_to :booking
end
