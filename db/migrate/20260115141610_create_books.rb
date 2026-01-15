class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.string :cover_image_url
      t.text :recommendation_tags
      t.integer :target_grade_min
      t.integer :target_grade_max

      t.timestamps
    end
  end
end
