class ResumesController < ApplicationController
  RESUME_PATH = Rails.root.join("public/resume.pdf").freeze

  def show
    if File.file?(RESUME_PATH)
      send_file RESUME_PATH,
                filename: "Winston-Juliand-Sitranata-Resume.pdf",
                type: "application/pdf",
                disposition: "attachment"
    else
      render "errors/not_found", status: :not_found
    end
  end
end
