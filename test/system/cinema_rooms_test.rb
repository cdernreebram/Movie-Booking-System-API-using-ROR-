require "application_system_test_case"

class CinemaRoomsTest < ApplicationSystemTestCase
  setup do
    @cinema_room = cinema_rooms(:one)
  end

  test "visiting the index" do
    visit cinema_rooms_url
    assert_selector "h1", text: "Cinema rooms"
  end

  test "should create cinema room" do
    visit cinema_rooms_url
    click_on "New cinema room"

    fill_in "Cinema", with: @cinema_room.cinema_id
    fill_in "Cinema room type", with: @cinema_room.cinema_room_type_id
    fill_in "Name", with: @cinema_room.name
    click_on "Create Cinema room"

    assert_text "Cinema room was successfully created"
    click_on "Back"
  end

  test "should update Cinema room" do
    visit cinema_room_url(@cinema_room)
    click_on "Edit this cinema room", match: :first

    fill_in "Cinema", with: @cinema_room.cinema_id
    fill_in "Cinema room type", with: @cinema_room.cinema_room_type_id
    fill_in "Name", with: @cinema_room.name
    click_on "Update Cinema room"

    assert_text "Cinema room was successfully updated"
    click_on "Back"
  end

  test "should destroy Cinema room" do
    visit cinema_room_url(@cinema_room)
    click_on "Destroy this cinema room", match: :first

    assert_text "Cinema room was successfully destroyed"
  end
end
