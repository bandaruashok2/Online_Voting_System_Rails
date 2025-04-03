class AddElectionIdToVoters < ActiveRecord::Migration[8.0]
  def change
    add_column :voters, :election_id, :integer
  end
end
