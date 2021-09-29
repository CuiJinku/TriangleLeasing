class Application < ApplicationRecord
  belongs_to :property
  belongs_to :applicant
  # validates_inclusion_of :result, :in => %w( Approved Rejected Processing )
  # enum result: { "0": "Approved", "1": "Rejected",  "2": "Processing" }
  # enum result: {"Approved": 0, "Rejected": 1,"Processing": 2}


end
