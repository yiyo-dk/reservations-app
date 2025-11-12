class AddProfilePictureToHosts < ActiveRecord::Migration[7.1]
  def change
    add_column :hosts, :profile_picture_url, :string
  end
end
