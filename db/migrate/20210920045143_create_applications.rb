class CreateApplications < ActiveRecord::Migration[6.1]
  def change
    create_table :applications do |t|
      t.string :applicant
      t.datetime :datename
      t.string :property
      t.string :result

      t.timestamps
    end
  end
end
