class CreateSeats < ActiveRecord::Migration[7.2]
  def change
    create_table :seats do |t|
      t.integer :number
      t.references :cinema_room, null: false, foreign_key: true
      t.references :seat_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
