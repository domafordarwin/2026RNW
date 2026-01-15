class CreateExams < ActiveRecord::Migration[8.1]
  def change
    create_table :exams do |t|
      t.string :title
      t.integer :target_grade
      t.integer :time_limit
      t.integer :status

      t.timestamps
    end
  end
end
