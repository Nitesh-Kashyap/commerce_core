class CreateSupportTicketUpdates < ActiveRecord::Migration[8.0]
  def change
    create_table :support_ticket_updates do |t|
      t.references :support_ticket, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :from_status
      t.integer :to_status, null: false
      t.text :comment, null: false

      t.timestamps
    end

    add_index :support_ticket_updates, :to_status
  end
end
