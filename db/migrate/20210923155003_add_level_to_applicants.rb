class AddLevelToApplicants < ActiveRecord::Migration[6.1]
  def change
    add_column :applicants, :lever, :integer
  end
end
