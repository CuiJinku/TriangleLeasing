class Application < ApplicationRecord

  validates_inclusion_of :result, :in => %w( Approved Rejected Processing )
end
