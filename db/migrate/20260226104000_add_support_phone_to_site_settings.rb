class AddSupportPhoneToSiteSettings < ActiveRecord::Migration[8.0]
  def change
    add_column :site_settings, :support_phone, :string
  end
end
