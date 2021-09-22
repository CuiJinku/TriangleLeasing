class CreateProperties < ActiveRecord::Migration[6.1]
  def change
    create_table :properties do |t|
      t.string :name
      t.string :address
      t.string :size
      t.boolean :pets
      t.boolean :inunit_laundry
      t.boolean :parking
      t.integer :terms_available
      t.date :earliest_start_date
      t.float :application_fee
      t.float :monthly_fee
      t.string :property_occupied

      t.timestamps
    end
  end
end
