class ElectionsController < ApplicationController
    before_action :set_election, only: [:show, :destroy]
  
    def index
      @elections = Election.all
    end
  
    def new
      @election = Election.new
    end
  
    def create
      @election = Election.new(election_params)
      if @election.save
        flash[:notice] = "Election created successfully!"
        redirect_to elections_path
      else
        flash[:alert] = "Failed to create election."
        render :new, status: :unprocessable_entity
      end
    end
  
    def show
      @election = Election.find_by(id: params[:id])
      if @election.nil?
        flash[:alert] = "Election not found"
        redirect_to elections_path and return
      end
      @candidates = @election.candidates
    end
      
      
      def destroy
        @election = Election.find(params[:id])
        if @election.destroy
          flash[:notice] = "Election deleted successfully."
        else
          flash[:alert] = "Error deleting election."
        end
        redirect_to elections_path
      end
      

      def remove_candidate
        @election = Election.find(params[:election_id])
        @candidate = @election.candidates.find(params[:id])
        
        if @candidate.destroy
          flash[:notice] = "Candidate removed successfully."
        else
          flash[:alert] = "Failed to remove candidate."
        end
    
        redirect_to election_path(@election) # Or wherever you want to redirect after removal
      end

      def results
        @election = Election.find(params[:id])
        @candidates = @election.candidates
      
        if session[:voter_id].present?
          @voter = Voter.find_by(id: session[:voter_id])
      
          if @voter.present?
            @voter_votes = Vote.includes(:candidate).where(voter_id: @voter.id)
          else
            Rails.logger.debug "No voter found for session ID: #{session[:voter_id]}"
            @voter_votes = []
          end
      
          Rails.logger.debug "Session Voter ID: #{session[:voter_id]}"
          Rails.logger.debug "Voter Found: #{@voter.inspect}"
          Rails.logger.debug "Voter Votes: #{@voter_votes.inspect}"
        else
          Rails.logger.debug "No voter session found"
          @voter_votes = []
        end
      
        @results = @candidates.map do |candidate|
          {
            candidate: candidate,
            party: candidate.party,
            total_votes: Vote.where(candidate_id: candidate.id).count
          }
        end
      
        render 'results'
      end
  
    private
  
    def set_election
      @election = Election.find(params[:id])
    end
  
    def election_params
      params.require(:election).permit(:name, :description)
    end

    def voting_page
      @election = Election.find(params[:id])
      @candidates = @election.candidates  # Fetch all candidates in this election
    end

  end
  