class CreateEducations < ActiveRecord::Migration[8.1]
  def change
    create_table :educations do |t|
      t.string :school, null: false
      t.string :degree, null: false
      t.string :location
      t.date :starts_on
      t.date :ends_on
      t.string :note
      t.json :highlights, null: false, default: []
      t.integer :position, null: false, default: 0

      t.timestamps
    end
    add_index :educations, [ :school, :degree ], unique: true
  end
end
