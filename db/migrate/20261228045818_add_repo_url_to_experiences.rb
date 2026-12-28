class AddRepoUrlToExperiences < ActiveRecord::Migration[8.1]
  def change
    add_column :experiences, :repo_url, :string
  end
end
