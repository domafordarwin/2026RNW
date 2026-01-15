class CreateParentChildren < ActiveRecord::Migration[8.1]
  def change
    create_table :parent_children do |t|
      t.references :parent, null: false, foreign_key: { to_table: :users }
      t.references :child, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :parent_children, [ :parent_id, :child_id ], unique: true
  end
end
