class AddPartyToCandidates < ActiveRecord::Migration[8.0]
  def change
    add_reference :candidates, :party, foreign_key: true, null: true
  end
end
