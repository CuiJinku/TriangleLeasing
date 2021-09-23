class Leasingagent < ApplicationRecord



  validates :agent_id, :presence => true, :uniquess => true
  validates :name, :presence => true
  validates :password, :presence => true
  validates :email, :presence => true
  validates :phone_number, :presence => true

end
