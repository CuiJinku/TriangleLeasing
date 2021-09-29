class Administer < ApplicationRecord
  has_secure_password
  
  validates :admin_id, :presence => true, :uniqueness => true
  validates :name, :presence => true
  validates :password, :presence => true
  validates :email, :presence => true
  validates :phone_number, :presence => true

  # rails generate scaffold Administer :uniq :string :string email:string phone_number:string
end
