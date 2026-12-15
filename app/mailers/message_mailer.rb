class MessageMailer < ApplicationMailer
  default to: -> { Site.email }

  def notification(message)
    @message = message
    mail(
      subject: "[Portfolio] New message from #{@message.name}",
      reply_to: @message.email
    )
  end
end
