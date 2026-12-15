class ApplicationMailer < ActionMailer::Base
  default from: -> { ENV["SMTP_FROM"].presence || ENV["SMTP_USER_NAME"].presence || Site.email }
  layout "mailer"
end
