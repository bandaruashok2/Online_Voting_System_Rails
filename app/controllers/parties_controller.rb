class PartiesController < ApplicationController
    before_action :set_party, only: [:show]
  
    def show
        @party = Party.find(params[:id])
        @election = @party.election
        @votes = Vote.where(candidate_id: @party.candidates.pluck(:id))
        @voters = Voter.where(id: @votes.pluck(:voter_id))
      end
  
    private
  
    def set_party
      @party = Party.find(params[:id])
    end
  end
  