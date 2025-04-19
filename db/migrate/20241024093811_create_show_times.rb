class CreateShowTimes < ActiveRecord::Migration[7.2]
  def change
    create_table :show_times do |t|
      t.datetime :start_time
      t.datetime :end_time
      t.references :movie, null: false, foreign_key: true
      t.references :cinema, null: false, foreign_key: true

      t.timestamps
    end
  end
end
