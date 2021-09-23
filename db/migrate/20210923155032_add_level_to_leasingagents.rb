class AddLevelToLeasingagents < ActiveRecord::Migration[6.1]
  def change
    add_column :leasingagents, :lever, :integer
  end
end
