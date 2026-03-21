class SettingsController < ApplicationController
  def show
    @settings = Setting.current
    @templates = AuditTemplate.all
  end

  def update
    @settings = Setting.current
    if @settings.update(settings_params)
      redirect_to settings_path, notice: "Settings saved."
    else
      @templates = AuditTemplate.all
      render :show, status: :unprocessable_entity
    end
  end

  private

  def settings_params
    params.require(:setting).permit(:store_name, :default_template_id)
  end
end
