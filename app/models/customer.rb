class Customer < ApplicationRecord
  enum :status, [ :inactive, :active, :archived ]
  has_many :prescriptions

  validates :name, presence: true, uniqueness: { scope: :reference_no }
end
