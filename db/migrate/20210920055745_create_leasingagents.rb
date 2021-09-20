class CreateLeasingagents < ActiveRecord::Migration[6.1]
  def change
    create_table :leasingagents do |t|
      t.string :agent_id
      t.string :name
      t.string :password
      t.string :email
      t.string :phone_number

      t.timestamps
    end
    add_index :leasingagents, :agent_id, unique: true
  end
end
