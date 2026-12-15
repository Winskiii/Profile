class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.string :summary, null: false
      t.text :description
      t.string :role
      t.integer :year
      t.integer :kind, null: false, default: 0
      t.json :tags, null: false, default: []
      t.json :stack, null: false, default: []
      t.json :built, null: false, default: []
      t.string :repo_url
      t.string :live_url
      t.boolean :featured, null: false, default: false
      t.integer :position, null: false, default: 0

      t.timestamps
    end
    add_index :projects, :slug, unique: true
    add_index :projects, :position
  end
end
