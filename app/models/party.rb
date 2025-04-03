class Party < ApplicationRecord
    has_many :votes  # ✅ This means a party can receive many votes
    has_many :candidates, dependent: :destroy
    belongs_to :election  # ✅ Ensure this association exists

    validates :name, presence: true, uniqueness: { scope: :election_id }
  validates :partysymbol, presence: true
end
