# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2024_10_24_093853) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "bookings", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.decimal "total_price"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_bookings_on_user_id"
  end

  create_table "cinema_room_types", force: :cascade do |t|
    t.string "name"
    t.decimal "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "cinema_rooms", force: :cascade do |t|
    t.string "name"
    t.bigint "cinema_id", null: false
    t.bigint "cinema_room_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cinema_id"], name: "index_cinema_rooms_on_cinema_id"
    t.index ["cinema_room_type_id"], name: "index_cinema_rooms_on_cinema_room_type_id"
  end

  create_table "cinemas", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "movie_types", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "movies", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.bigint "movie_type_id", null: false
    t.bigint "cinema_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cinema_id"], name: "index_movies_on_cinema_id"
    t.index ["movie_type_id"], name: "index_movies_on_movie_type_id"
  end

  create_table "seat_types", force: :cascade do |t|
    t.string "name"
    t.decimal "price"
    t.integer "seat_quantity"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "seats", force: :cascade do |t|
    t.integer "number"
    t.bigint "cinema_room_id", null: false
    t.bigint "seat_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cinema_room_id"], name: "index_seats_on_cinema_room_id"
    t.index ["seat_type_id"], name: "index_seats_on_seat_type_id"
  end

  create_table "show_times", force: :cascade do |t|
    t.datetime "start_time"
    t.datetime "end_time"
    t.bigint "movie_id", null: false
    t.bigint "cinema_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cinema_id"], name: "index_show_times_on_cinema_id"
    t.index ["movie_id"], name: "index_show_times_on_movie_id"
  end

  create_table "tickets", force: :cascade do |t|
    t.decimal "price"
    t.bigint "show_time_id", null: false
    t.bigint "seat_id", null: false
    t.bigint "booking_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["booking_id"], name: "index_tickets_on_booking_id"
    t.index ["seat_id"], name: "index_tickets_on_seat_id"
    t.index ["show_time_id"], name: "index_tickets_on_show_time_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "bookings", "users"
  add_foreign_key "cinema_rooms", "cinema_room_types"
  add_foreign_key "cinema_rooms", "cinemas"
  add_foreign_key "movies", "cinemas"
  add_foreign_key "movies", "movie_types"
  add_foreign_key "seats", "cinema_rooms"
  add_foreign_key "seats", "seat_types"
  add_foreign_key "show_times", "cinemas"
  add_foreign_key "show_times", "movies"
  add_foreign_key "tickets", "bookings"
  add_foreign_key "tickets", "seats"
  add_foreign_key "tickets", "show_times"
end
