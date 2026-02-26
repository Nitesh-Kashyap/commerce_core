class CreateSiteSettings < ActiveRecord::Migration[8.0]
  def change
    create_table :site_settings do |t|
      t.string :site_name, null: false
      t.string :tagline
      t.string :primary_color, null: false, default: "#0f4cdb"
      t.string :secondary_color, null: false, default: "#0837a6"
      t.string :support_email

      t.timestamps
    end
  end
end
