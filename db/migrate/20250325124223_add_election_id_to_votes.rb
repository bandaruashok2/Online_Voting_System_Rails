class AddElectionIdToVotes < ActiveRecord::Migration[8.0]
  def change
    # Step 1: Add election_id column without NOT NULL constraint
    add_reference :votes, :election, null: true, foreign_key: true

    # Step 2: Backfill existing records with default election_id (adjust this)
    default_election_id = Election.first&.id || 1 # Change `1` if necessary
    Vote.where(election_id: nil).update_all(election_id: default_election_id)

    # Step 3: Enforce NOT NULL constraint
    change_column_null :votes, :election_id, false
  end
end
