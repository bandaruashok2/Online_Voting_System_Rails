class CreateVotes < ActiveRecord::Migration[8.0]
  def change
    create_table :votes do |t|
      t.references :candidate, foreign_key: true, null: false
      t.references :voter, foreign_key: true, null: false
      t.timestamps
    end
  end
end
