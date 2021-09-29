class Applicant < ApplicationRecord
  has_secure_password
  
  validates :applicant_id, :presence => true, :uniqueness => true
  validates :name, :presence => true
  validates :password, :presence => true
  validates :email, :presence => true
  validates :phone_number, :presence => true
  has_many :applications

  attr_accessor :lever
  attribute :lever, :integer, default: 1
end
