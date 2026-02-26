class CreateGiftCards < ActiveRecord::Migration[8.0]
  def change
    create_table :gift_cards do |t|
      t.references :user, null: false, foreign_key: true
      t.string :code, null: false
      t.decimal :initial_amount, precision: 10, scale: 2, null: false
      t.decimal :remaining_amount, precision: 10, scale: 2, null: false
      t.integer :status, null: false, default: 0
      t.datetime :expires_at
      t.text :note

      t.timestamps
    end

    add_index :gift_cards, :code, unique: true
    add_index :gift_cards, :status
  end
end
