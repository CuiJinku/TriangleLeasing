class Property < ApplicationRecord

  has_one :waitlist

  validates :name, :presence => true
  validates :address, :presence => true
  validates :size, :presence => true
  validates :terms_available, :presence => true
  validates :earliest_start_date, :presence => true
  validates :application_fee, :presence => true
  validates :monthly_fee, :presence => true
  validates :property_occupied, :presence => true
  # validates :pets, :presence => true
  # validates :inunit_laundry, :presence => true
  # validates :parking, :presence => true

end
