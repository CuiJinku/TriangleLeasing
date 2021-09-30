class AddPasswordDigestToAdministers < ActiveRecord::Migration[6.1]
  def change
    add_column :administers, :password_digest, :string
  end
end
