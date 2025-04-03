class AddPartySymbolToParties < ActiveRecord::Migration[8.0]
  def change
    add_column :parties, :partysymbol, :string
  end
end
