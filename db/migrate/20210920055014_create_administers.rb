class CreateAdministers < ActiveRecord::Migration[6.1]
  def change
    create_table :administers do |t|
      t.string :admin_id
      t.string :name
      t.string :password
      t.string :email
      t.string :phone_number

      t.timestamps
    end
    add_index :administers, :admin_id, unique: true
  end
end
