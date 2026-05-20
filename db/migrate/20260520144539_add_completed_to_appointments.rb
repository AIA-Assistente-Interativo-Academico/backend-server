class AddCompletedToAppointments < ActiveRecord::Migration[8.1]
  def change
    add_column :appointments, :completed, :boolean, default: false, null: false
  end
end
