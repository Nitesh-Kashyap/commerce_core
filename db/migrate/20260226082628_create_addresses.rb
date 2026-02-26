class CreateAddresses < ActiveRecord::Migration[8.0]
  def change
    create_table :addresses do |t|
      t.references :user, null: false, foreign_key: true
      t.string :line1
      t.string :city
      t.string :state
      t.string :pincode
      t.string :country

      t.timestamps
    end
  end
end
