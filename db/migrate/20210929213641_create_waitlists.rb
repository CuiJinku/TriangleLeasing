class CreateWaitlists < ActiveRecord::Migration[6.1]
  def change
    create_table :waitlists do |t|
      t.string :applicant
      t.string :result

      t.timestamps
    end
  end
end
