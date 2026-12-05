# 環境変数 USER_NAME と PASSWORD があれば、Gmail の SMTP でメールを送る。
# テストでは実際に送らない (config/environments/test.rb の :test を使う)。
if ENV["USER_NAME"].present? && !Rails.env.test?
  Rails.application.configure do
    config.action_mailer.delivery_method = :smtp
    config.action_mailer.raise_delivery_errors = true
    config.action_mailer.smtp_settings = {
      enable_starttls_auto: true,
      address: "smtp.gmail.com",
      port: 587,
      domain: "smtp.gmail.com",
      authentication: "plain",
      user_name: ENV["USER_NAME"],
      password: ENV["PASSWORD"]
    }
  end
end
