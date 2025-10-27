class CreateUserReservations < ActiveRecord::Migration[7.1]
  def change
    create_table :user_reservations do |t|
      t.references :user, null: false, foreign_key: true
      t.references :reservation, null: false, foreign_key: true
      t.string :status, null: false, default: "pendiente"

      t.timestamps
    end
  end
end
