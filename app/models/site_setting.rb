class SiteSetting < ApplicationRecord
  has_one_attached :logo

  THEMES = {
    "royal_blue" => {
      name: "Royal Blue (Free)",
      primary: "#0f4cdb",
      secondary: "#0837a6"
    },
    "emerald_green" => {
      name: "Emerald Green (Free)",
      primary: "#0f766e",
      secondary: "#0a544f"
    },
    "sunset_orange" => {
      name: "Sunset Orange (Free)",
      primary: "#ea580c",
      secondary: "#c2410c"
    },
    "custom" => {
      name: "Custom Colors"
    }
  }.freeze

  validates :site_name, presence: true
  validates :primary_color, :secondary_color, format: { with: /\A#(?:\h{3}|\h{6})\z/, message: "must be a valid hex color" }
  validates :theme_key, inclusion: { in: THEMES.keys }

  def self.current
    first_or_create!(
      site_name: "Commerce Core",
      tagline: "Trusted marketplace for modern shopping",
      primary_color: "#0f4cdb",
      secondary_color: "#0837a6",
      support_email: "nb9397@gmail.com",
      support_phone: "8789790456",
      theme_key: "royal_blue"
    )
  end

  def resolved_primary_color
    return primary_color if theme_key == "custom"

    THEMES.fetch(theme_key).fetch(:primary)
  end

  def resolved_secondary_color
    return secondary_color if theme_key == "custom"

    THEMES.fetch(theme_key).fetch(:secondary)
  end

  def theme_label
    THEMES.fetch(theme_key).fetch(:name)
  end

  def self.theme_options
    THEMES.map { |key, config| [config.fetch(:name), key] }
  end
end
