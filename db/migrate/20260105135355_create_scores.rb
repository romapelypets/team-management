class CreateScores < ActiveRecord::Migration[8.1]
  def change
    create_table :scores do |t|
      t.references :team, null: false, foreign_key: true
      t.date :match_date
      t.integer :points

      t.timestamps
    end
  end
end
