class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.text :body, null: false
      t.string :ip_hash

      t.timestamps
    end
    add_index :messages, :created_at
  end
end
