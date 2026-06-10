class CreateStudyLogs < ActiveRecord::Migration[7.2]
  def change
    create_table :study_logs do |t|
      t.string :title
      t.text :content
      t.integer :study_time
      t.date :studied_on
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
