class Candidate < ApplicationRecord
  belongs_to :election
  belongs_to :party
  has_many :votes, dependent: :destroy
  has_one_attached :party_logo  # Attach party logo using Active Storage

  validates :name, presence: true
  validates :party, presence: true
  validates :party_logo, 
            blob: { content_type: ['image/png', 'image/jpg', 'image/jpeg'], size_range: 1..5.megabytes }

end
