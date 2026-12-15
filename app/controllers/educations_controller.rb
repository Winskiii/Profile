class EducationsController < ApplicationController
  def show
    @education = Education.find_by!(slug: params[:slug])
    @photos = helpers.education_photos(@education)
    ordered = Education.ordered.to_a
    index = ordered.index(@education)
    @previous_education = index && index > 0 ? ordered[index - 1] : nil
    @next_education = index ? ordered[index + 1] : nil
  end
end
