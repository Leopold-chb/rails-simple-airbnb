class CreateReservations < ActiveRecord::Migration[7.1]
  def change
    create_table :reservations do |t|
      t.references :flat, null: false, foreign_key: true
      t.date :start_date
      t.date :end_date
      t.integer :number_of_guests
      t.string :guest_name
      t.string :guest_email
      t.string :status

      t.timestamps
    end
  end
end
