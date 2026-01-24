class CreateCouncilMembers < ActiveRecord::Migration[8.1]
  def change
    create_table :council_members do |t|
      t.references :municipality, null: false, foreign_key: true
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :suffix
      t.integer :title
      t.integer :seat_type
      t.string :ward
      t.integer :party
      t.string :email
      t.string :phone
      t.date :term_start
      t.date :term_end
      t.boolean :active, default: true
      t.text :bio
      t.string :photo_url
      t.string :slug, null: false

      t.timestamps
    end

    add_index :council_members, [ :municipality_id, :active ]
    add_index :council_members, [ :municipality_id, :slug ], unique: true
  end
end
