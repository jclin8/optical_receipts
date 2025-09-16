class PrescriptionsController < ApplicationController
  before_action :collect_data, only: [:new, :create, :edit, :update]
  before_action :set_prescription, only: %i[ show edit update destroy ]

  # GET /prescriptions or /prescriptions.json
  def index
    @prescriptions = Prescription.all
  end

  # GET /prescriptions/1 or /prescriptions/1.json
  def show
  end

  # GET /prescriptions/new
  def new
    @customer = Customer.find(params[:customer_id]) if params[:customer_id]
    @prescription = Prescription.new(customer: @customer)
  end

  # GET /prescriptions/1/edit
  def edit
  end

  # POST /prescriptions or /prescriptions.json
  def create
    # Support both nested and non-nested style by trusting the posted customer_id
    @prescription = Prescription.new(prescription_params)
  
    respond_to do |format|
      if @prescription.save
        format.html { redirect_to @prescription, notice: "Prescription was successfully created." }
        format.json { render :show, status: :created, location: @prescription }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @prescription.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /prescriptions/1 or /prescriptions/1.json
  def update
    respond_to do |format|
      if @prescription.update(prescription_params)
        format.html { redirect_to @prescription, notice: "Prescription was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @prescription }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @prescription.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /prescriptions/1 or /prescriptions/1.json
  def destroy
    @prescription.destroy!

    respond_to do |format|
      format.html { redirect_to prescriptions_path, notice: "Prescription was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_prescription
      @prescription = Prescription.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def prescription_params
      # Permit both legacy and new attribute names
      params.require(:prescription).permit(
        :customer_id,
        :dominant_eye,
        :rx_number,
        :pg_number,
        :so_number,
        unaided_va: {},
        current_rx: {},
        subjective_rx: {},
        final_rx: {},
        position_of_wear: {},
        final_cl_rx: {}
      )
    end

    def collect_data
      @customers = Customer.active
    end
end
