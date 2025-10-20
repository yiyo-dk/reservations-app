class AddFieldsToReservations < ActiveRecord::Migration[7.1]
  def change
    add_column :reservations, :reservation_type, :string
    add_column :reservations, :start_date, :date
    add_column :reservations, :end_date, :date
    add_column :reservations, :more_info, :text
  end
end
