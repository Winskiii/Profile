class MessagesController < ApplicationController
  rate_limit to: 5, within: 10.minutes, only: :create, with: -> { render_rate_limited }

  def create
    if params[:website].present?
      # Honeypot triggered: respond like success without storing spam.
      Rails.logger.info("[Contact] Honeypot triggered, message discarded")
      return respond_success
    end

    @message = Message.new(message_params)
    @message.ip_hash = Message.hash_ip(request.remote_ip)

    if @message.save
      Rails.logger.info("[Contact] Message ##{@message.id} stored from #{@message.name}")
      deliver_notification_if_configured(@message)
      respond_success
    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.update(
            "contact_form",
            partial: "messages/form",
            locals: { message: @message, sent: false }
          ), status: :unprocessable_entity
        end
        format.html { redirect_to root_path(anchor: "contact"), alert: "Please check the contact form fields." }
      end
    end
  end

  private
    def message_params
      params.expect(message: [ :name, :email, :body ])
    end

    def respond_success
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.update(
            "contact_form",
            partial: "messages/form",
            locals: { message: Message.new, sent: true }
          )
        end
        format.html { redirect_to root_path(anchor: "contact"), notice: "Message received." }
      end
    end

    def render_rate_limited
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.update(
            "contact_form",
            partial: "messages/form",
            locals: { message: Message.new, sent: false, rate_limited: true }
          ), status: :too_many_requests
        end
        format.html do
          render plain: "Too many messages. Please wait a few minutes or email #{Site.email}.",
                 status: :too_many_requests
        end
      end
    end

    def deliver_notification_if_configured(message)
      if ResendNotifier.configured?
        ResendNotifier.deliver(message)
      elsif smtp_configured?
        MessageMailer.notification(message).deliver_now
      end
    rescue StandardError => e
      Rails.logger.error("[Contact] Email notification failed: #{e.class}: #{e.message}")
    end

    def smtp_configured?
      Rails.application.credentials.dig(:smtp, :address).present? || ENV["SMTP_ADDRESS"].present?
    end
end
