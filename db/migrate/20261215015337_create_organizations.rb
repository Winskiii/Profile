class CreateOrganizations < ActiveRecord::Migration[8.1]
  def change
    create_table :organizations do |t|
      t.string :name, null: false
      t.string :role, null: false
      t.string :location
      t.string :period_label
      t.text :description
      t.json :bullets, null: false, default: []
      t.integer :position, null: false, default: 0

      t.timestamps
    end
    add_index :organizations, [ :name, :role ], unique: true
  end
end
