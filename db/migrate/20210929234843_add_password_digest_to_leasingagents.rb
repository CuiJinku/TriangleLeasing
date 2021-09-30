class AddPasswordDigestToLeasingagents < ActiveRecord::Migration[6.1]
  def change
    add_column :leasingagents, :password_digest, :string
  end
end
