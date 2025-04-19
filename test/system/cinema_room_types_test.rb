require "application_system_test_case"

class CinemaRoomTypesTest < ApplicationSystemTestCase
  setup do
    @cinema_room_type = cinema_room_types(:one)
  end

  test "visiting the index" do
    visit cinema_room_types_url
    assert_selector "h1", text: "Cinema room types"
  end

  test "should create cinema room type" do
    visit cinema_room_types_url
    click_on "New cinema room type"

    fill_in "Name", with: @cinema_room_type.name
    fill_in "Price", with: @cinema_room_type.price
    click_on "Create Cinema room type"

    assert_text "Cinema room type was successfully created"
    click_on "Back"
  end

  test "should update Cinema room type" do
    visit cinema_room_type_url(@cinema_room_type)
    click_on "Edit this cinema room type", match: :first

    fill_in "Name", with: @cinema_room_type.name
    fill_in "Price", with: @cinema_room_type.price
    click_on "Update Cinema room type"

    assert_text "Cinema room type was successfully updated"
    click_on "Back"
  end

  test "should destroy Cinema room type" do
    visit cinema_room_type_url(@cinema_room_type)
    click_on "Destroy this cinema room type", match: :first

    assert_text "Cinema room type was successfully destroyed"
  end
end
