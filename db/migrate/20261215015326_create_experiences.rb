class CreateExperiences < ActiveRecord::Migration[8.1]
  def change
    create_table :experiences do |t|
      t.string :company, null: false
      t.string :role, null: false
      t.string :location
      t.string :employment_type
      t.date :starts_on, null: false
      t.date :ends_on
      t.boolean :current, null: false, default: false
      t.string :url
      t.text :summary
      t.json :bullets, null: false, default: []
      t.integer :position, null: false, default: 0

      t.timestamps
    end
    add_index :experiences, [ :company, :role ], unique: true
    add_index :experiences, :position
  end
end
