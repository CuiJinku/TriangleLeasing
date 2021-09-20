class LeasingagentsController < ApplicationController
  before_action :set_leasingagent, only: %i[ show edit update destroy ]

  # GET /leasingagents or /leasingagents.json
  def index
    @leasingagents = Leasingagent.all
  end

  # GET /leasingagents/1 or /leasingagents/1.json
  def show
  end

  # GET /leasingagents/new
  def new
    @leasingagent = Leasingagent.new
  end

  # GET /leasingagents/1/edit
  def edit
  end

  # POST /leasingagents or /leasingagents.json
  def create
    @leasingagent = Leasingagent.new(leasingagent_params)

    respond_to do |format|
      if @leasingagent.save
        format.html { redirect_to @leasingagent, notice: "Leasingagent was successfully created." }
        format.json { render :show, status: :created, location: @leasingagent }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @leasingagent.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /leasingagents/1 or /leasingagents/1.json
  def update
    respond_to do |format|
      if @leasingagent.update(leasingagent_params)
        format.html { redirect_to @leasingagent, notice: "Leasingagent was successfully updated." }
        format.json { render :show, status: :ok, location: @leasingagent }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @leasingagent.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /leasingagents/1 or /leasingagents/1.json
  def destroy
    @leasingagent.destroy
    respond_to do |format|
      format.html { redirect_to leasingagents_url, notice: "Leasingagent was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_leasingagent
      @leasingagent = Leasingagent.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def leasingagent_params
      params.require(:leasingagent).permit(:agent_id, :name, :password, :email, :phone_number)
    end
end
