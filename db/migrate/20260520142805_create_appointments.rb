class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.string :title
      t.text :description
      t.date :start_date
      t.time :start_time
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
