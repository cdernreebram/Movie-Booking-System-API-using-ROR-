class CinemaRoomTypesController < ApplicationController
  before_action :set_cinema_room_type, only: %i[ show edit update destroy ]

  # GET /cinema_room_types or /cinema_room_types.json
  def index
    @cinema_room_types = CinemaRoomType.all
  end

  # GET /cinema_room_types/1 or /cinema_room_types/1.json
  def show
  end

  # GET /cinema_room_types/new
  def new
    @cinema_room_type = CinemaRoomType.new
  end

  # GET /cinema_room_types/1/edit
  def edit
  end

  # POST /cinema_room_types or /cinema_room_types.json
  def create
    @cinema_room_type = CinemaRoomType.new(cinema_room_type_params)

    respond_to do |format|
      if @cinema_room_type.save
        format.html { redirect_to @cinema_room_type, notice: "Cinema room type was successfully created." }
        format.json { render :show, status: :created, location: @cinema_room_type }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @cinema_room_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /cinema_room_types/1 or /cinema_room_types/1.json
  def update
    respond_to do |format|
      if @cinema_room_type.update(cinema_room_type_params)
        format.html { redirect_to @cinema_room_type, notice: "Cinema room type was successfully updated." }
        format.json { render :show, status: :ok, location: @cinema_room_type }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @cinema_room_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /cinema_room_types/1 or /cinema_room_types/1.json
  def destroy
    @cinema_room_type.destroy!

    respond_to do |format|
      format.html { redirect_to cinema_room_types_path, status: :see_other, notice: "Cinema room type was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cinema_room_type
      @cinema_room_type = CinemaRoomType.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def cinema_room_type_params
      params.require(:cinema_room_type).permit(:name, :price)
    end
end
