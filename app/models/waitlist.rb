class Waitlist < ApplicationRecord
  belongs_to :property
  validates :applicant, :presence => true
  validates_inclusion_of :result, :in => %w( Approved Rejected Processing )
  validates :datename, :presence => true
end
