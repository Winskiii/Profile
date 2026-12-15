class AddSlugAndDescriptionToEducations < ActiveRecord::Migration[8.1]
  def change
    add_column :educations, :slug, :string
    add_column :educations, :description, :text

    reversible do |dir|
      dir.up do
        execute <<~SQL
          UPDATE educations
          SET slug = CASE
            WHEN school LIKE 'Institut Teknologi%' THEN 'its-surabaya'
            WHEN school LIKE 'SMA Kolese Loyola%' THEN 'sma-kolese-loyola'
            ELSE 'short-courses'
          END
          WHERE slug IS NULL
        SQL
      end
    end

    change_column_null :educations, :slug, false
    add_index :educations, :slug, unique: true
  end
end
