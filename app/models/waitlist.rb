class Waitlist < ApplicationRecord

  validates_inclusion_of :result, :in => %w( Approved Rejected Processing )
  belongs_to :property
  validates :applicant, :presence => true
  validates :datename, :presence => true
end
