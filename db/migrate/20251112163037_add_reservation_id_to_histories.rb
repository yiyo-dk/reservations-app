class AddReservationIdToHistories < ActiveRecord::Migration[7.1]
  def change
    add_reference :histories, :reservation, null: true, foreign_key: true
  end
end
