
class Election < ApplicationRecord
  has_many :candidates, dependent: :destroy
  has_many :voters, dependent: :destroy # Election has many voters

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
end