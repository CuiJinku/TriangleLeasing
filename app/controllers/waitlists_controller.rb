class WaitlistsController < ApplicationController
  before_action :set_waitlist, only: %i[ show edit update destroy ]
  # skip_before_action :verify_authenticity_token

  # GET /waitlists or /waitlists.json
  def index
    # if current_lever == 1          # applicant
    #   @waitlists = Waitlist.where(:applicant => current_applicant.name)
    # else
    #   @waitlists = Waitlist.all
    # end
    @waitlists = Waitlist.all
  end

  # GET /waitlists/1 or /waitlists/1.json
  def show
  end

  # GET /waitlists/new
  def new
    @waitlist = Waitlist.new
    if @property.nil?
      @property = Property.find(params[:property_id])
    end
    puts ("=================")
    puts (@propert)
    @applicant = current_applicant
  end

  # GET /waitlists/1/edit
  def edit
    if @property.nil?
      @waitlist = Waitlist.find(params[:id])
      @property = Property.find(@waitlist.property_id)
      puts ("==============+++++++++===")
      puts (@property.id)
    end
    # @applicant = current_applicant
  end

  # POST /waitlists or /waitlists.json
  def create
    @waitlist = Waitlist.new(waitlist_params)

    @property = Property.find(params[:waitlist][:property_id])
    puts ("==============+++++++++===")
    puts (@property)
    @waitlist.applicant = current_applicant.name

    respond_to do |format|
      if @waitlist.save
        format.html { redirect_to @waitlist, notice: "Waitlist was successfully created." }
        format.json { render :show, status: :created, location: @waitlist }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @waitlist.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /waitlists/1 or /waitlists/1.json
  def update
    @waitlist = Waitlist.find(params[:id])
    @property = Property.find(@waitlist.property_id)
    # We link the transaction to the user and their credit card
    # @waitlist.applicant = current_applicant
    # @applicant = @waitlist.applicant
    if waitlist_params[:result] == "Approved"
      puts ("==============+++++++++===")
      puts (@property)
      @property.update(property_occupied: current_applicant.name)
    end
    respond_to do |format|
      # if waitlist_params[:applicant] != @waitlist.applicant
      #   @waitlist.update(result: "Rejected")
      # # end
      if @waitlist.update(waitlist_params)


        format.html { redirect_to @waitlist, notice: "Waitlist was successfully updated." }
        format.json { render :show, status: :ok, location: @waitlist }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @waitlist.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /waitlists/1 or /waitlists/1.json
  def destroy
    @waitlist.destroy
    respond_to do |format|
      format.html { redirect_to waitlists_url, notice: "Waitlist was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_waitlist
      @waitlist = Waitlist.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def waitlist_params
      params.require(:waitlist).permit(:applicant, :result, :property_id)
    end
end
