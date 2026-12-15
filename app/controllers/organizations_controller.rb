class OrganizationsController < ApplicationController
  def show
    @organization = Organization.find_by!(slug: params[:slug])
    @photos = helpers.organization_photos(@organization)
    ordered = Organization.ordered.to_a
    index = ordered.index(@organization)
    @previous_organization = index && index > 0 ? ordered[index - 1] : nil
    @next_organization = index ? ordered[index + 1] : nil
  end
end
