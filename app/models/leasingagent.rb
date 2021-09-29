class Leasingagent < ApplicationRecord

  has_secure_password

  validates :agent_id, :presence => true, :uniqueness => true
  validates :name, :presence => true
  validates :password, :presence => true
  validates :email, :presence => true
  validates :phone_number, :presence => true

  attribute :lever, :integer, default: 2

end
