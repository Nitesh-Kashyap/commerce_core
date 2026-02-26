module ApplicationHelper
  def money(amount)
    number_to_currency(amount || 0)
  end

  def current_site_setting
    @current_site_setting ||= SiteSetting.current
  end

  def site_name
    current_site_setting.site_name
  end

  def site_tagline
    current_site_setting.tagline
  end

  def resolved_primary_color
    current_site_setting.resolved_primary_color
  end

  def resolved_secondary_color
    current_site_setting.resolved_secondary_color
  end
end
