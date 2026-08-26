class AddRudeToKittens < ActiveRecord::Migration[8.1]
  def change
    add_column :kittens, :rude, :string
  end
end
