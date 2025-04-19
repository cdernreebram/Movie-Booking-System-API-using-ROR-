class SeatTypesController < ApplicationController
  before_action :set_seat_type, only: %i[ show edit update destroy ]

  # GET /seat_types or /seat_types.json
  def index
    @seat_types = SeatType.all
  end

  # GET /seat_types/1 or /seat_types/1.json
  def show
  end

  # GET /seat_types/new
  def new
    @seat_type = SeatType.new
  end

  # GET /seat_types/1/edit
  def edit
  end

  # POST /seat_types or /seat_types.json
  def create
    @seat_type = SeatType.new(seat_type_params)

    respond_to do |format|
      if @seat_type.save
        format.html { redirect_to @seat_type, notice: "Seat type was successfully created." }
        format.json { render :show, status: :created, location: @seat_type }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @seat_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /seat_types/1 or /seat_types/1.json
  def update
    respond_to do |format|
      if @seat_type.update(seat_type_params)
        format.html { redirect_to @seat_type, notice: "Seat type was successfully updated." }
        format.json { render :show, status: :ok, location: @seat_type }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @seat_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /seat_types/1 or /seat_types/1.json
  def destroy
    @seat_type.destroy!

    respond_to do |format|
      format.html { redirect_to seat_types_path, status: :see_other, notice: "Seat type was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_seat_type
      @seat_type = SeatType.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def seat_type_params
      params.require(:seat_type).permit(:name, :price, :seat_quantity)
    end
end
