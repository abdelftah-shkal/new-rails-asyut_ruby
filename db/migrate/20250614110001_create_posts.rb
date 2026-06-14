class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title
      t.text :body
      t.references :user, null: false, foreign_key: true
      t.integer :creator_id, null: false

      t.timestamps
    end

    add_foreign_key :posts, :users, column: :creator_id
    add_index :posts, :creator_id
  end
end
