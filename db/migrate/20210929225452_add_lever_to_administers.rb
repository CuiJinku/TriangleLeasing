class AddLeverToAdministers < ActiveRecord::Migration[6.1]
  def change
    add_column :administers, :lever, :integer, default: 3
  end
end
