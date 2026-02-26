namespace :client do
  desc "Bootstrap a new client instance: rake client:bootstrap[site_name,admin_email,admin_password]"
  task :bootstrap, [:site_name, :admin_email, :admin_password] => :environment do |_task, args|
    site_name = args[:site_name].presence || "Commerce Core"
    admin_email = args[:admin_email].presence || "admin@demo.com"
    admin_password = args[:admin_password].presence || "password123"

    setting = SiteSetting.current
    setting.update!(
      site_name: site_name,
      tagline: "Trusted marketplace powered by #{site_name}",
      support_email: admin_email
    )

    admin = User.find_or_initialize_by(email: admin_email)
    admin.password = admin_password
    admin.password_confirmation = admin_password
    admin.role = :admin
    admin.save!

    ["Men's Wear", "Women's Wear", "Others"].each do |name|
      Category.find_or_create_by!(slug: name.parameterize) { |category| category.name = name }
    end

    puts "Client bootstrap complete"
    puts "Site: #{setting.site_name}"
    puts "Admin: #{admin.email}"
  end
end
