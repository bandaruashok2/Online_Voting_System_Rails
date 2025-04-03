class AddImageToParties < ActiveRecord::Migration[8.0]
  def change
    add_column :parties, :image, :string
  end
end
