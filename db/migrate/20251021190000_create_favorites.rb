class CreateFavorites < ActiveRecord::Migration[7.1]
  def change
    create_table :favorites, id: false do |t|
      t.primary_key :id_fav
      t.bigint :id_user, null: false
      t.bigint :res_id, null: false

      t.timestamps
    end

    add_index :favorites, [:id_user, :res_id], unique: true, name: "index_favorites_on_user_and_res"
    add_foreign_key :favorites, :users, column: :id_user
    add_foreign_key :favorites, :reservations, column: :res_id
  end
end
