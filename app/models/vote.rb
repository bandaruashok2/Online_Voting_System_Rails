class Vote < ApplicationRecord
    belongs_to :voter  # ✅ This ensures a vote belongs to a voter
    belongs_to :candidate  # ✅ This ensures a vote belongs to a party
    belongs_to :party
    belongs_to :election

    validates :voter_id, uniqueness: { scope: :election_id, message: "has already voted in this election!" }
end
