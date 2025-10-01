class CreateHosts < ActiveRecord::Migration[7.1]
  def change
    create_table :hosts do |t|
      t.string :hostname
      t.string :email
      t.string :password_digest

      t.timestamps
    end
  end
end
