class AdministersController < ApplicationController
  before_action :set_administer, only: %i[ show edit update destroy ]
  skip_before_action :authorized, only: [:index]

  # GET /administers or /administers.json
  def index
    @administers = Administer.all
  end

  # GET /administers/1 or /administers/1.json
  def show
  end

  # GET /administers/new
  def new
    @administer = Administer.new
  end

  # GET /administers/1/edit
  def edit
  end

  # POST /administers or /administers.json
  def create
    @administer = Administer.new(administer_params)

    respond_to do |format|
      if @administer.save
        format.html { redirect_to @administer, notice: "Administer was successfully created." }
        format.json { render :show, status: :created, location: @administer }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @administer.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /administers/1 or /administers/1.json
  def update
    respond_to do |format|
      if @administer.update(administer_params)
        format.html { redirect_to @administer, notice: "Administer was successfully updated." }
        format.json { render :show, status: :ok, location: @administer }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @administer.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /administers/1 or /administers/1.json
  def destroy
    @administer.destroy
    respond_to do |format|
      format.html { redirect_to administers_url, notice: "Administer was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_administer
      @administer = Administer.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def administer_params
      params.require(:administer).permit(:admin_id, :name, :password, :email, :phone_number)
    end
end
