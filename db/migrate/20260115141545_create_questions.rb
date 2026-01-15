class CreateQuestions < ActiveRecord::Migration[8.1]
  def change
    create_table :questions do |t|
      t.references :exam, null: false, foreign_key: true
      t.string :category
      t.text :content_html
      t.jsonb :options
      t.integer :correct_answer
      t.integer :score
      t.integer :difficulty

      t.timestamps
    end
  end
end
