class RenameContextToContentInMessages < ActiveRecord::Migration[7.1]
def change
    rename_column :messages, :context, :content
  end
end
