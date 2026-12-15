class ProjectsController < ApplicationController
  def show
    @project = Project.find_by!(slug: params[:slug])
    ordered = Project.ordered.to_a
    index = ordered.index(@project)
    @previous_project = index && index > 0 ? ordered[index - 1] : nil
    @next_project = index ? ordered[index + 1] : nil
  end
end
