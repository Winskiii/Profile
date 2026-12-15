class AddSlugToOrganizations < ActiveRecord::Migration[8.1]
  def change
    add_column :organizations, :slug, :string

    reversible do |dir|
      dir.up do
        execute <<~SQL
          DELETE FROM organizations
          WHERE name LIKE 'Basic Media Schooling%'
        SQL
        execute <<~SQL
          UPDATE organizations
          SET slug = CASE
            WHEN name LIKE 'HMTC%' THEN 'hmtc-its'
            WHEN name LIKE '%IDSECCONF%' THEN 'idsecconf'
            ELSE lower(replace(name, ' ', '-'))
          END
          WHERE slug IS NULL
        SQL
      end
    end

    change_column_null :organizations, :slug, false
    add_index :organizations, :slug, unique: true
  end
end
