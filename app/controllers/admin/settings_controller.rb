class Admin::SettingsController < Admin::BaseController
  def edit
    @site_setting = SiteSetting.current
  end

  def update
    @site_setting = SiteSetting.current

    if @site_setting.update(site_setting_params)
      redirect_to edit_admin_setting_path, notice: "Brand settings updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def site_setting_params
    params.require(:site_setting).permit(:site_name, :tagline, :support_email, :support_phone, :theme_key, :primary_color, :secondary_color, :logo)
  end
end
