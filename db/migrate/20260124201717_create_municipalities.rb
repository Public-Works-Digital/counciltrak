class CreateMunicipalities < ActiveRecord::Migration[8.1]
  def change
    create_table :municipalities do |t|
      t.string :name, null: false
      t.string :state, limit: 2, null: false
      t.string :county
      t.string :website
      t.integer :population
      t.integer :government_type
      t.integer :council_size
      t.integer :ward_count
      t.string :timezone, default: "Eastern Time (US & Canada)"
      t.string :slug, null: false

      t.timestamps
    end

    add_index :municipalities, [ :state, :name ], unique: true
    add_index :municipalities, :slug, unique: true
  end
end
