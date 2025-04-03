class RemoveImageFromParties < ActiveRecord::Migration[8.0]
  def change
    remove_column :parties, :image, :string
  end
end
