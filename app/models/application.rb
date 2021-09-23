class Application < ApplicationRecord
  belongs_to :property
  belongs_to :applicant
  validates_inclusion_of :result, :in => %w( Approved Rejected Processing )
  validates :datename, :presence => true
end
