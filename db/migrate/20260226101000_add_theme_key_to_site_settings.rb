class AddThemeKeyToSiteSettings < ActiveRecord::Migration[8.0]
  def change
    add_column :site_settings, :theme_key, :string, null: false, default: "royal_blue"
  end
end
