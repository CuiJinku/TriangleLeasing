class Administer < ApplicationRecord

  validates :admin_id, :presence => true
  validates :name, :presence => true
  validates :password, :presence => true

  rails generate scaffold Administer :uniq :string :string email:string phone_number:string
end
