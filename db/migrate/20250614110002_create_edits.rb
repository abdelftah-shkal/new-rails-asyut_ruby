class CreateEdits < ActiveRecord::Migration[8.1]
  def change
    create_table :edits do |t|
      t.references :editor, null: false, foreign_key: { to_table: :users }
      t.references :post, null: false, foreign_key: true

      t.timestamps
    end

    add_index :edits, [:editor_id, :post_id], unique: true
  end
end
