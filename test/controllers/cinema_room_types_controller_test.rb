require "test_helper"

class CinemaRoomTypesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cinema_room_type = cinema_room_types(:one)
  end

  test "should get index" do
    get cinema_room_types_url
    assert_response :success
  end

  test "should get new" do
    get new_cinema_room_type_url
    assert_response :success
  end

  test "should create cinema_room_type" do
    assert_difference("CinemaRoomType.count") do
      post cinema_room_types_url, params: { cinema_room_type: { name: @cinema_room_type.name, price: @cinema_room_type.price } }
    end

    assert_redirected_to cinema_room_type_url(CinemaRoomType.last)
  end

  test "should show cinema_room_type" do
    get cinema_room_type_url(@cinema_room_type)
    assert_response :success
  end

  test "should get edit" do
    get edit_cinema_room_type_url(@cinema_room_type)
    assert_response :success
  end

  test "should update cinema_room_type" do
    patch cinema_room_type_url(@cinema_room_type), params: { cinema_room_type: { name: @cinema_room_type.name, price: @cinema_room_type.price } }
    assert_redirected_to cinema_room_type_url(@cinema_room_type)
  end

  test "should destroy cinema_room_type" do
    assert_difference("CinemaRoomType.count", -1) do
      delete cinema_room_type_url(@cinema_room_type)
    end

    assert_redirected_to cinema_room_types_url
  end
end
