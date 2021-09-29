class ApplicationsController < ApplicationController
  before_action :set_application, only: %i[ show edit update destroy ]

  # GET /applications or /applications.json
  def index
    @applications = Application.all
    puts ("=========++++++++++")
    puts (@applications)
    @applications.each do |application|
      puts application.result
      puts application.applicant_id
      puts application.property_id
    end
  end

  # GET /applications/1 or /applications/1.json
  def show
  end

  # GET /applications/new
  def new
    @application = Application.new
    if @property.nil?
      @property = Property.find(params[:property_id])
      puts ("============"+params[:property_id])
    end
    @applicant = current_applicant
  end

  # GET /applications/1/edit
  def edit
    if @property.nil?
      @application = Application.find(params[:id])
      @property = Property.find(@application.property_id)

    end
    @applicant = current_applicant
  end

  # POST /applications or /applications.json
  def create

    puts("application_creat begin ===============")
    puts (application_params)
    puts("application_creat end ===============")
    @application = Application.new(application_params)
    puts (params[:property_id])
    @property = Property.find(params[:application][:property_id])
    puts (params[:property_id])
    # We link the transaction to the user and their credit card
    @application.applicant = current_applicant
    # We update the original product quantity
    # @product.quantity = @product.quantity - @transaction.quantity
    # @product.save

    respond_to do |format|
      if @application.save
        format.html { redirect_to @application, notice: "Application was successfully created." }
        format.json { render :show, status: :created, location: @application }
      else
        puts "else"
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @application.errors, status: :unprocessable_entity }
      end
    end
  end
  # PATCH/PUT /applications/1 or /applications/1.json
  def update
    puts("update_creat begin ===============")
    puts (application_params)
    puts("application_creat end ===============")
    @application = Application.find(params[:id])
    puts (params[:property_id])
    @property = Property.find(@application.property_id)
    puts (params[:property_id])
    # We link the transaction to the user and their credit card
    @application.applicant = current_applicant
    respond_to do |format|
      if @application.update(application_params)
        format.html { redirect_to @application, notice: "Application was successfully updated." }
        format.json { render :show, status: :ok, location: @application }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @application.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /applications/1 or /applications/1.json
  def destroy
    @application.destroy
    respond_to do |format|
      format.html { redirect_to applications_url, notice: "Application was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_application
      @application = Application.find(params[:id])
      puts params
    end

    # Only allow a list of trusted parameters through.
    def application_params

      params.require(:application).permit(:result, :property_id)

    end
end
