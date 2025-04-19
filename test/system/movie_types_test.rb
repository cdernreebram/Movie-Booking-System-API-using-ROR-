require "application_system_test_case"

class MovieTypesTest < ApplicationSystemTestCase
  setup do
    @movie_type = movie_types(:one)
  end

  test "visiting the index" do
    visit movie_types_url
    assert_selector "h1", text: "Movie types"
  end

  test "should create movie type" do
    visit movie_types_url
    click_on "New movie type"

    fill_in "Name", with: @movie_type.name
    click_on "Create Movie type"

    assert_text "Movie type was successfully created"
    click_on "Back"
  end

  test "should update Movie type" do
    visit movie_type_url(@movie_type)
    click_on "Edit this movie type", match: :first

    fill_in "Name", with: @movie_type.name
    click_on "Update Movie type"

    assert_text "Movie type was successfully updated"
    click_on "Back"
  end

  test "should destroy Movie type" do
    visit movie_type_url(@movie_type)
    click_on "Destroy this movie type", match: :first

    assert_text "Movie type was successfully destroyed"
  end
end
