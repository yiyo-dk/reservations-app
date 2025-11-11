class RemovePriceFromReservations < ActiveRecord::Migration[7.1]
  def change
    remove_column :reservations, :price, :integer
  end
end
