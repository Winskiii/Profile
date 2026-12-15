class SitemapsController < ApplicationController
  def show
    @projects = Project.ordered
    @educations = Education.ordered
    @organizations = Organization.ordered
    @base_url = Site.base_url.to_s.chomp("/")
    expires_in 1.hour, public: true
    render formats: :xml
  end
end
