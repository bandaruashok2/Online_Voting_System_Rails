# class Voter < ApplicationRecord
#     validates :voter_id, uniqueness: true
#     has_one :vote  # ✅ This means each voter has one vote
# end
  
class Voter < ApplicationRecord
    validates :voter_id, uniqueness: true
    has_one :vote  # ✅ This means each voter has one vote
    belongs_to :election  # Ensure a voter is linked to an election
    has_many :votes, dependent: :destroy

  validates :name, presence: true
  validates :age, numericality: { greater_than_or_equal_to: 18 }
  validates :gender, presence: true
  validates :email, presence: true, uniqueness: true
end
  