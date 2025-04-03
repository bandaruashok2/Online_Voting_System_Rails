class AddPartyIdToVotes < ActiveRecord::Migration[8.0]
  def change
    add_column :votes, :party_id, :integer
  end
end
