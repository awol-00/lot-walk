class AuditVehiclesController < ApplicationController
  before_action :set_audit
  before_action :set_vehicle, only: [:show, :update]

  def search
    query = params[:q]&.strip
    if query.blank?
      render turbo_stream: turbo_stream.update("search-results", partial: "audit_vehicles/empty")
      return
    end

    @vehicles = @audit.audit_vehicles.where("vin LIKE ?", "%#{query}%")

    if @vehicles.any?
      render turbo_stream: turbo_stream.update("search-results", partial: "audit_vehicles/results", locals: { vehicles: @vehicles, audit: @audit })
    else
      render turbo_stream: turbo_stream.update("search-results", partial: "audit_vehicles/not_found", locals: { query: query, audit: @audit })
    end
  end

  def show
    @template = @audit.audit_template
  end

  def create
    vin = params[:full_vin]&.strip
    if vin.present?
      result = VinDecoder.decode(vin)
      @vehicle = @audit.audit_vehicles.create!(
        vin: vin,
        source: "lot",
        status: "not_on_gl",
        year: result&.dig(:year),
        make: result&.dig(:make),
        model: result&.dig(:model),
        trim: result&.dig(:trim)
      )
      redirect_to audit_audit_vehicle_path(@audit, @vehicle), notice: "Vehicle added — not on GL."
    else
      redirect_to walk_audit_path(@audit), alert: "Please enter a full VIN."
    end
  rescue ActiveRecord::RecordNotUnique, ActiveRecord::RecordInvalid
    redirect_to walk_audit_path(@audit), alert: "Vehicle with that VIN already exists in this audit."
  end

  def update
    respond_to do |format|
      if @vehicle.update(vehicle_params)
        unless params.dig(:audit_vehicle, :not_found_reason)
          @vehicle.update!(status: @vehicle.source == "lot" ? "not_on_gl" : "found")
        end
        format.html { redirect_to walk_audit_path(@audit), notice: "#{@vehicle.year_make_model_trim} marked as done." }
        format.json { head :ok }
      else
        format.html do
          @template = @audit.audit_template
          render :show, status: :unprocessable_entity
        end
        format.json { head :unprocessable_entity }
      end
    end
  end

  private

  def set_audit
    @audit = Audit.find(params[:audit_id])
  end

  def set_vehicle
    @vehicle = @audit.audit_vehicles.find(params[:id])
  end

  def vehicle_params
    params.require(:audit_vehicle).permit(
      :q1_answer, :q2_answer, :q3_answer, :q4_answer, :q4_notes,
      :q5_answer, :q6_answer, :q7_answer, :q8_notes, :notes, :not_found_reason
    )
  end
end
