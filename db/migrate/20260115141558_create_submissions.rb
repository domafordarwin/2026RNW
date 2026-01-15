class CreateSubmissions < ActiveRecord::Migration[8.1]
  def change
    create_table :submissions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :exam, null: false, foreign_key: true
      t.datetime :started_at
      t.datetime :submitted_at
      t.integer :total_score
      t.jsonb :answers
      t.jsonb :result_analysis

      t.timestamps
    end
  end
end
