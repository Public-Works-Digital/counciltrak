class CreateMunicipalityFollows < ActiveRecord::Migration[8.1]
  def change
    create_table :municipality_follows do |t|
      t.references :user, null: false, foreign_key: true
      t.references :municipality, null: false, foreign_key: true
      t.boolean :notifications_enabled, default: true

      t.timestamps
    end

    add_index :municipality_follows, [ :user_id, :municipality_id ], unique: true
  end
end
