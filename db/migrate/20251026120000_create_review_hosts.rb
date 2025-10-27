class CreateReviewHosts < ActiveRecord::Migration[7.0]
  def change
    create_table :review_hosts, primary_key: :revh_id do |t|
      t.string :title
      t.text :description
      t.integer :rating
      t.references :user, null: false, foreign_key: true
      t.references :host, null: false, foreign_key: true

      t.timestamps
    end
  end
end
