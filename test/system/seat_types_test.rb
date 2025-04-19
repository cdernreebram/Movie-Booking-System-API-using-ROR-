require "application_system_test_case"

class SeatTypesTest < ApplicationSystemTestCase
  setup do
    @seat_type = seat_types(:one)
  end

  test "visiting the index" do
    visit seat_types_url
    assert_selector "h1", text: "Seat types"
  end

  test "should create seat type" do
    visit seat_types_url
    click_on "New seat type"

    fill_in "Name", with: @seat_type.name
    fill_in "Price", with: @seat_type.price
    fill_in "Seat quantity", with: @seat_type.seat_quantity
    click_on "Create Seat type"

    assert_text "Seat type was successfully created"
    click_on "Back"
  end

  test "should update Seat type" do
    visit seat_type_url(@seat_type)
    click_on "Edit this seat type", match: :first

    fill_in "Name", with: @seat_type.name
    fill_in "Price", with: @seat_type.price
    fill_in "Seat quantity", with: @seat_type.seat_quantity
    click_on "Update Seat type"

    assert_text "Seat type was successfully updated"
    click_on "Back"
  end

  test "should destroy Seat type" do
    visit seat_type_url(@seat_type)
    click_on "Destroy this seat type", match: :first

    assert_text "Seat type was successfully destroyed"
  end
end
