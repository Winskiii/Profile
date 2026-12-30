class PagesController < ApplicationController
  def home
    @experiences = Experience.ordered
    @projects = Project.ordered
    @lead_project = @projects.find(&:featured?) || @projects.first
    @index_projects = @projects.reject { |p| p == @lead_project }
    @skill_groups = SkillGroup.ordered
    @educations = Education.ordered
    @organizations = Organization.ordered
    @github_contributions = GithubContributions.fetch
    @message = Message.new
  end
end
