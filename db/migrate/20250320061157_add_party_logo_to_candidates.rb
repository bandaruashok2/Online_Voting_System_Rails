class AddPartyLogoToCandidates < ActiveRecord::Migration[8.0]
  def change
    add_column :candidates, :party_logo, :string
  end
end
