class CreateVoters < ActiveRecord::Migration[8.0]
  def change
    create_table :voters do |t|
      t.string :name
      t.integer :age
      t.string :gender
      t.string :email
      t.string :voter_id

      t.timestamps
    end
  end
end
