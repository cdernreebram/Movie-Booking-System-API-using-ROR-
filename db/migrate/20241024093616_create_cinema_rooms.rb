class CreateCinemaRooms < ActiveRecord::Migration[7.2]
  def change
    create_table :cinema_rooms do |t|
      t.string :name
      t.references :cinema, null: false, foreign_key: true
      t.references :cinema_room_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
