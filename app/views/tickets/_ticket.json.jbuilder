json.extract! ticket, :id, :price, :show_time_id, :seat_id, :booking_id, :created_at, :updated_at
json.url ticket_url(ticket, format: :json)
