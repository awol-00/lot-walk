class AuditTemplatesController < ApplicationController
  before_action :set_template, only: [:edit, :update, :destroy]

  def index
    @templates = AuditTemplate.all
  end

  def new
    @template = AuditTemplate.new
  end

  def create
    @template = AuditTemplate.new(template_params)
    if @template.save
      redirect_to audit_templates_path, notice: "Template created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @template.update(template_params)
      redirect_to audit_templates_path, notice: "Template updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @template.destroy
    redirect_to audit_templates_path, notice: "Template deleted."
  end

  private

  def set_template
    @template = AuditTemplate.find(params[:id])
  end

  def template_params
    params.require(:audit_template).permit(
      :name, :q1_active, :q2_active, :q3_active, :q4_active,
      :q5_active, :q6_active, :q7_active, :q8_active
    )
  end
end
