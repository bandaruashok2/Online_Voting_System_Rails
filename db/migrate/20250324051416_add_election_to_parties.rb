class AddElectionToParties < ActiveRecord::Migration[8.0]
  def change
    add_reference :parties, :election, foreign_key: true
  end
end
