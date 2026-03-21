class AuditsController < ApplicationController
  before_action :set_audit, only: [:show, :walk, :report, :complete, :destroy]

  def index
    @audits = Audit.recent
  end

  def new
    @audit = Audit.new(audit_date: Date.today)
    @templates = AuditTemplate.all
    if @templates.empty?
      @default_template = AuditTemplate.create!(name: "Default")
      @templates = AuditTemplate.all
    end
  end

  def create
    @audit = Audit.new(audit_params)
    @audit.status = "in_progress"

    if @audit.save
      if params[:csv_file].present?
        result = CsvImporter.import(@audit, params[:csv_file])
        if result[:success]
          @audit.audit_vehicles.each do |vehicle|
            VinDecodeJob.perform_later(vehicle.id)
          end
          redirect_to @audit, notice: "#{result[:count]} vehicles loaded. Ready to start."
        else
          redirect_to @audit, alert: result[:error]
        end
      else
        redirect_to @audit, notice: "Audit created. Upload a CSV to add vehicles."
      end
    else
      @templates = AuditTemplate.all
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def walk
    @template = @audit.audit_template
  end

  def report
    @found = @audit.found_vehicles
    @not_found = @audit.not_found_vehicles
    @not_on_gl = @audit.not_on_gl_vehicles
  end

  def complete
    @audit.complete!
    redirect_to report_audit_path(@audit), notice: "Audit marked as complete."
  end

  def destroy
    @audit.destroy
    redirect_to audits_path, notice: "Audit deleted."
  end

  private

  def set_audit
    @audit = Audit.find(params[:id])
  end

  def audit_params
    params.require(:audit).permit(:name, :audit_date, :created_by, :audit_template_id)
  end
end
