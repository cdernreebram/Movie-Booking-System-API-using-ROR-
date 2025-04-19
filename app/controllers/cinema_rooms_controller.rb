class CinemaRoomsController < ApplicationController
  before_action :set_cinema_room, only: %i[ show edit update destroy ]

  # GET /cinema_rooms or /cinema_rooms.json
  def index
    @cinema_rooms = CinemaRoom.all
  end

  # GET /cinema_rooms/1 or /cinema_rooms/1.json
  def show
  end

  # GET /cinema_rooms/new
  def new
    @cinema_room = CinemaRoom.new
  end

  # GET /cinema_rooms/1/edit
  def edit
  end

  # POST /cinema_rooms or /cinema_rooms.json
  def create
    @cinema_room = CinemaRoom.new(cinema_room_params)

    respond_to do |format|
      if @cinema_room.save
        format.html { redirect_to @cinema_room, notice: "Cinema room was successfully created." }
        format.json { render :show, status: :created, location: @cinema_room }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @cinema_room.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /cinema_rooms/1 or /cinema_rooms/1.json
  def update
    respond_to do |format|
      if @cinema_room.update(cinema_room_params)
        format.html { redirect_to @cinema_room, notice: "Cinema room was successfully updated." }
        format.json { render :show, status: :ok, location: @cinema_room }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @cinema_room.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /cinema_rooms/1 or /cinema_rooms/1.json
  def destroy
    @cinema_room.destroy!

    respond_to do |format|
      format.html { redirect_to cinema_rooms_path, status: :see_other, notice: "Cinema room was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cinema_room
      @cinema_room = CinemaRoom.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def cinema_room_params
      params.require(:cinema_room).permit(:name, :cinema_id, :cinema_room_type_id)
    end
end
