class Waitlist < ApplicationRecord
  belongs_to :property
  validates :applicant, :presence => true
  # validates_inclusion_of :result, :in => %w( Approved Rejected Processing )
  enum result: { Approved: 0, Rejected: 1, Processing: 2 }
  validates :datename, :presence => true
end
