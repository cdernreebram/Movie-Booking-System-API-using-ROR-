require "test_helper"

class CinemaRoomsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cinema_room = cinema_rooms(:one)
  end

  test "should get index" do
    get cinema_rooms_url
    assert_response :success
  end

  test "should get new" do
    get new_cinema_room_url
    assert_response :success
  end

  test "should create cinema_room" do
    assert_difference("CinemaRoom.count") do
      post cinema_rooms_url, params: { cinema_room: { cinema_id: @cinema_room.cinema_id, cinema_room_type_id: @cinema_room.cinema_room_type_id, name: @cinema_room.name } }
    end

    assert_redirected_to cinema_room_url(CinemaRoom.last)
  end

  test "should show cinema_room" do
    get cinema_room_url(@cinema_room)
    assert_response :success
  end

  test "should get edit" do
    get edit_cinema_room_url(@cinema_room)
    assert_response :success
  end

  test "should update cinema_room" do
    patch cinema_room_url(@cinema_room), params: { cinema_room: { cinema_id: @cinema_room.cinema_id, cinema_room_type_id: @cinema_room.cinema_room_type_id, name: @cinema_room.name } }
    assert_redirected_to cinema_room_url(@cinema_room)
  end

  test "should destroy cinema_room" do
    assert_difference("CinemaRoom.count", -1) do
      delete cinema_room_url(@cinema_room)
    end

    assert_redirected_to cinema_rooms_url
  end
end
