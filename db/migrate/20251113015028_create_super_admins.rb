class CreateSuperAdmins < ActiveRecord::Migration[7.1]
  def change
    create_table :super_admins do |t|
      t.string :email
      t.string :password_digest

      t.timestamps
    end
  end
end
