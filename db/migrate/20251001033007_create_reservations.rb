class CreateReservations < ActiveRecord::Migration[7.1]
  def change
    create_table :reservations do |t|
      t.string :name
      t.text :description
      t.string :status
      t.integer :capacity
      t.string :location
      t.integer :price
      t.references :host, null: false, foreign_key: true

      t.timestamps
    end
  end
end
