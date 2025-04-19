require "test_helper"

class SeatTypesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @seat_type = seat_types(:one)
  end

  test "should get index" do
    get seat_types_url
    assert_response :success
  end

  test "should get new" do
    get new_seat_type_url
    assert_response :success
  end

  test "should create seat_type" do
    assert_difference("SeatType.count") do
      post seat_types_url, params: { seat_type: { name: @seat_type.name, price: @seat_type.price, seat_quantity: @seat_type.seat_quantity } }
    end

    assert_redirected_to seat_type_url(SeatType.last)
  end

  test "should show seat_type" do
    get seat_type_url(@seat_type)
    assert_response :success
  end

  test "should get edit" do
    get edit_seat_type_url(@seat_type)
    assert_response :success
  end

  test "should update seat_type" do
    patch seat_type_url(@seat_type), params: { seat_type: { name: @seat_type.name, price: @seat_type.price, seat_quantity: @seat_type.seat_quantity } }
    assert_redirected_to seat_type_url(@seat_type)
  end

  test "should destroy seat_type" do
    assert_difference("SeatType.count", -1) do
      delete seat_type_url(@seat_type)
    end

    assert_redirected_to seat_types_url
  end
end
