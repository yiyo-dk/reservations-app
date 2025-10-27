class CreateHistories < ActiveRecord::Migration[7.1]
  def change
    create_table :histories do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :reservation_type
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end
